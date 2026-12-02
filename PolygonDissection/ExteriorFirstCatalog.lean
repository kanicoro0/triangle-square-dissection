import PolygonDissection.ExteriorCoverFibers

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook

/-- Slice the two-disk construction before computing block fields, so
exhaustiveness of the first catalog is independent of every fiber proof. -/
def catalogSlice (m : Model) (first : List Block) (n r : Nat) :=
  let right := partials m (indices m true)
  (partials m (indices m false)).zipIdx.all fun (a,i) => i%n != r ||
    right.all fun d => a.charge+d.charge != 0 || match blockOf m a d with
      | none => true
      | some b => !possible m.leaves.length (fullMask m.vertices.size) [] b || first.contains b

theorem catalog_complete {m first n} (pos : 0<n)
    (tests : ∀ i : Fin n, catalogSlice m first n i=true)
    {c} (ad : blockAt m c.bits=some c)
    (ok : possible m.leaves.length (fullMask m.vertices.size) [] c=true) : c∈first := by
  let a := partOf m c.bits (indices m false)
  let d := partOf m c.bits (indices m true)
  have ha := partials_cover m c.bits (indices m false)
  have hd := partials_cover m c.bits (indices m true)
  obtain ⟨i,hi⟩ := List.getElem?_of_mem ha
  have h := List.all_eq_true.mp (tests ⟨i%n,Nat.mod_lt _ pos⟩) _ (List.mk_mem_zipIdx_iff_getElem?.mpr hi)
  simp only [bne_self_eq_false,Bool.false_or] at h
  have row := List.all_eq_true.mp h _ hd
  change blockOf m a d=some c at ad
  have charge : a.charge+d.charge=0 := by
    by_contra bad
    simp [blockOf,Id.run,bad] at ad
  change (a.charge+d.charge != 0 || _) = true at row
  dsimp [a,d] at ad
  simpa [charge,ad,ok,List.contains_iff_mem] using row

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.catalog_complete
