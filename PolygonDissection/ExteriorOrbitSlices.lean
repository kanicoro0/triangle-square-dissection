import PolygonDissection.ExteriorOrbitClosure

namespace PolygonDissection.ExteriorPortWords.Search

def orbitAt {n} (s : List (Nat × Nat)) (arrows : List (ExclusionArrow n)) (k : Nat × Nat) :=
  s.contains k || arrows.any fun a => a.src==k && s.contains a.dst

/-- Slices use original model indices. A duplicated model at a different
position still needs its own original key. -/
def orbitProfile (n i : Nat) (s : List (Nat × Nat)) (arrows : List (ExclusionArrow n))
    (parts residue : Nat) :=
  match (recorded n)[i]? with
  | none => true
  | some p => (modelList p).zipIdx.all fun (m,k) => k%parts != residue ||
      !(m.vertices.size>12 && distinctChords m && !(keysOf (Registry.checked n)).contains (i,k)) ||
      orbitAt s arrows (i,k)

theorem orbitCover_of_profiles {n parts s} {arrows : List (ExclusionArrow n)}
    (pos : 0<parts) (checks : ∀ i : Fin (recorded n).length, ∀ r : Fin parts,
      orbitProfile n i s arrows parts r=true) :
    orbitCover (residualKeys n) s arrows=true := by
  apply List.all_eq_true.mpr
  intro key hk
  obtain ⟨⟨p,i⟩,hp,hk⟩ := List.mem_flatMap.mp hk
  obtain ⟨⟨m,k⟩,hm,hk⟩ := List.mem_filterMap.mp hk
  have atI := List.mk_mem_zipIdx_iff_getElem?.mp hp
  have hi : i<(recorded n).length := (List.getElem?_eq_some_iff.mp atI).1
  have check := checks ⟨i,hi⟩ ⟨k%parts,Nat.mod_lt _ pos⟩
  simp only [orbitProfile,atI] at check
  have row := List.all_eq_true.mp check (m,k) hm
  change (if m.vertices.size>12 && distinctChords m && !(keysOf (Registry.checked n)).contains (i,k) then some (i,k) else none)=some key at hk
  split at hk
  next h =>
    obtain rfl := Option.some.inj hk
    simpa only [bne_self_eq_false,Bool.false_or,h,Bool.not_true,orbitAt] using row
  next => contradiction

theorem seed_exclusions_of_registry {n} {seeds : List (Nat × Nat)}
    (all : seeds.all ((keysOf (Registry.checked n)).contains ·)=true) :
    ∀ k∈seeds, IndexedExclusion n k := by
  rintro ⟨i,k⟩ hk m hm b hb
  exact Registry.excluded (List.contains_iff_mem.mp (List.all_eq_true.mp all _ hk)) hm hb

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.orbitCover_of_profiles
#print axioms PolygonDissection.ExteriorPortWords.Search.seed_exclusions_of_registry
