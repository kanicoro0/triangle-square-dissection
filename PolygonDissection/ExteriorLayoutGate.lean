import PolygonDissection.ExteriorDiagramChords
import PolygonDissection.ExteriorKernelFamily

namespace PolygonDissection.ExteriorPortWords.Search

/-- A frozen list of potentially needed keys for one profile. It may
overestimate; only omitted actual positions require a geometry check. -/
def layoutGate (n i : Nat) (retained : List Nat) :=
  match (recorded n)[i]? with
  | none => true
  | some p => (modelList p).zipIdx.all fun (m,k) =>
      retained.contains k || !(m.vertices.size>12 && distinctChords m)

def layoutKeys (rows : List (List Nat)) :=
  rows.zipIdx.flatMap fun (ks,i) => ks.map fun k => (i,k)

structure LayoutInventory (n : Nat) where
  rows : List (List Nat)
  size : (recorded n).length≤rows.length
  tested : ∀ i : Fin rows.length, layoutGate n i rows[i]=true

theorem LayoutInventory.mem {n} (inv : LayoutInventory n) {i k m}
    (idx : lookup n i k=some m) (large : m.vertices.size>12) (distinct : distinctChords m=true) :
    (i,k)∈layoutKeys inv.rows := by
  unfold lookup at idx
  cases hp : (recorded n)[i]? with
  | none => simp [hp] at idx
  | some p =>
    simp only [hp,Option.bind_some] at idx
    have hi := lt_of_lt_of_le (List.getElem?_eq_some_iff.mp hp).1 inv.size
    have h := inv.tested ⟨i,hi⟩
    simp only [layoutGate,hp] at h
    have mem : k∈inv.rows[i] := by
      simpa [large,distinct] using List.all_eq_true.mp h _ (List.mk_mem_zipIdx_iff_getElem?.mpr idx)
    exact List.mem_flatMap.mpr ⟨_,List.mk_mem_zipIdx_iff_getElem?.mpr (List.getElem?_eq_getElem hi),
      List.mem_map.mpr ⟨_,mem,rfl⟩⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.LayoutInventory.mem
