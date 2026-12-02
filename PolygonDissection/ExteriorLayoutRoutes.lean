import PolygonDissection.ExteriorLayoutIndex
import PolygonDissection.ExteriorLayoutGate
import PolygonDissection.ExteriorOrbitSlices

namespace PolygonDissection.ExteriorPortWords.Search

def layoutRouted {n} (known seeds : List (Nat × Nat)) (arrows : List (ExclusionArrow n)) (k : Nat × Nat) :=
  known.contains k || orbitAt seeds arrows k

theorem routed_of_index_rows {n} {rows : List (List Nat)} {known seeds edges} {arrows : List (ExclusionArrow n)}
    (eq : arrows.map (fun a => (a.src,a.dst))=edges)
    (checks : ∀ i : Fin rows.length, indexRow known seeds edges i rows[i]=true) :
    (layoutKeys rows).all (layoutRouted known seeds arrows)=true := by
  apply List.all_eq_true.mpr
  intro key h
  obtain ⟨⟨row,i⟩,pair,h⟩ := List.mem_flatMap.mp h
  obtain ⟨k,hk,rfl⟩ := List.mem_map.mp h
  obtain ⟨bound,same⟩ := List.getElem?_eq_some_iff.mp (List.mk_mem_zipIdx_iff_getElem?.mp pair)
  have check := checks ⟨i,bound⟩
  rw [show rows[(⟨i,bound⟩ : Fin rows.length)] = row from same] at check
  simpa only [layoutRouted,orbitAt,←eq,List.any_map,Function.comp_apply] using List.all_eq_true.mp check k hk

/-- The geometric inventory is stable across registry updates. -/
theorem orbitCover_of_inventory {n} (inv : LayoutInventory n) {known seeds : List (Nat × Nat)}
    {arrows : List (ExclusionArrow n)} (registered : known ⊆ keysOf (Registry.checked n))
    (routed : (layoutKeys inv.rows).all (layoutRouted known seeds arrows)=true) :
    orbitCover (residualKeys n) seeds arrows=true := by
  apply List.all_eq_true.mpr
  intro key h
  obtain ⟨⟨p,i⟩,hp,h⟩ := List.mem_flatMap.mp h
  obtain ⟨⟨m,k⟩,hm,h⟩ := List.mem_filterMap.mp h
  have atI := List.mk_mem_zipIdx_iff_getElem?.mp hp
  have atK := List.mk_mem_zipIdx_iff_getElem?.mp hm
  have lookupEq : lookup n i k=some m := by simp [lookup,atI,atK]
  change (if m.vertices.size>12 && distinctChords m && !(keysOf (Registry.checked n)).contains (i,k)
    then some (i,k) else none)=some key at h
  split at h
  next gate =>
    obtain rfl := Option.some.inj h
    simp only [Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at gate
    have row := List.all_eq_true.mp routed _ (inv.mem lookupEq gate.1.1 gate.1.2)
    rcases Bool.or_eq_true_iff.mp row with old|via
    · have has := List.contains_iff_mem.mpr (registered (List.contains_iff_mem.mp old))
      simp_all
    · exact via
  next => contradiction

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.orbitCover_of_inventory
