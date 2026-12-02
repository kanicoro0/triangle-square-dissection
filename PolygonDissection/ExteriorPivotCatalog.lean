import PolygonDissection.ExteriorFamilyPivot

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook

/-- Each shard accounts for whole disk partials, so a memory-deferred
large unordered fork can be checked independently of its child proofs. -/
def choiceSlice (m : Model) (p : Pivot) (prior next : List Block) (n r : Nat) :=
  let right := partials m (indices m true)
  (partials m (indices m false)).zipIdx.all fun (a,i) => i%n != r ||
    right.all fun d => a.charge+d.charge != 0 || match blockOf m a d with
      | none => true
      | some c => !(p.hits c && joins m prior c) || next.contains c

theorem atBlocks_of_slices {m p prior next n} (valid : Pivot.valid m p) (pos : 0<n)
    (tested : ∀ i : Fin n, choiceSlice m p prior next n i=true)
    (children : ∀ c∈next, AtBlocks m (c::prior)) : AtBlocks m prior := by
  apply atBlocks_of_choices valid _ children
  intro c adm hit ok
  let a := partOf m c.bits (indices m false)
  let d := partOf m c.bits (indices m true)
  have ha := partials_cover m c.bits (indices m false)
  have hd := partials_cover m c.bits (indices m true)
  obtain ⟨i,hi⟩ := List.getElem?_of_mem ha
  have h := List.all_eq_true.mp (tested ⟨i%n,Nat.mod_lt _ pos⟩) _ (List.mk_mem_zipIdx_iff_getElem?.mpr hi)
  simp only [bne_self_eq_false,Bool.false_or] at h
  have row := List.all_eq_true.mp h _ hd
  change blockOf m a d=some c at adm
  have charge : a.charge+d.charge=0 := by
    by_contra bad
    simp [blockOf,Id.run,bad] at adm
  change (a.charge+d.charge != 0 || _) = true at row
  dsimp [a,d] at adm
  simpa [charge,adm,hit,ok,List.contains_iff_mem] using row

theorem choiceSlice_halves {m p prior next n r} (pos : 0<n)
    (lo : choiceSlice m p prior next (2*n) r=true)
    (hi : choiceSlice m p prior next (2*n) (r+n)=true) : choiceSlice m p prior next n r=true := by
  unfold choiceSlice at *
  apply List.all_eq_true.mpr; rintro ⟨b,i⟩ mem
  by_cases hit : (i % n)=r
  · have sub : (i % (2*n))=r ∨ (i % (2*n))=r+n := by
      have h : (i % (2*n)) % n=r := by rw [Nat.mod_mod_of_dvd _ (dvd_mul_left n 2),hit]
      have le := Nat.mod_lt i (show 0<2*n by omega)
      by_cases small : (i % (2*n))<n
      · exact Or.inl ((Nat.mod_eq_of_lt small).symm.trans h)
      · right; have l : (i % (2*n))-n<n := by omega
        rw [Nat.mod_eq_sub_mod (by omega : n ≤ (i % (2*n))),Nat.mod_eq_of_lt l] at h
        omega
    rcases sub with h|h
    · simpa [h,hit] using List.all_eq_true.mp lo _ mem
    · simpa [h,hit] using List.all_eq_true.mp hi _ mem
  · simp [hit]

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.atBlocks_of_slices
