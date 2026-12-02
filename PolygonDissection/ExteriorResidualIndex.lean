import PolygonDissection.ExteriorResidualClosure

namespace PolygonDissection.ExteriorPortWords.Search
open ProblemStatement

/-- Enumerate the residual at the point that its original model is read.
Repeated layouts keep their original profile and layout positions. -/
def residualKeys (n : Nat) : List (Nat × Nat) :=
  (recorded n).zipIdx.flatMap fun (p,i) => (modelList p).zipIdx.filterMap fun (m,k) =>
    if m.vertices.size > 12 && distinctChords m && !(keysOf (Registry.checked n)).contains (i,k)
    then some (i,k) else none

theorem mem_residual {n i k : Nat} {m : Model} (idx : lookup n i k=some m)
    (distinct : distinctChords m=true) (large : m.vertices.size > 12)
    (missing : (i,k)∉keysOf (Registry.checked n)) : (i,k)∈residualKeys n := by
  unfold lookup at idx
  cases atI : (recorded n)[i]? with
  | none => simp [atI] at idx
  | some p =>
    simp [atI] at idx
    apply List.mem_flatMap.mpr
    refine ⟨(p,i),List.mk_mem_zipIdx_iff_getElem?.mpr atI,List.mem_filterMap.mpr ?_⟩
    exact ⟨(m,k),List.mk_mem_zipIdx_iff_getElem?.mpr idx,by simp [large,distinct,missing]⟩

theorem original_of_residual_keys
    (one : ∀ k∈residualKeys 1, ∀ m, lookup 1 k.1 k.2=some m → ∀ b∈bansFor m, ¬Candidate m b)
    (two : ∀ k∈residualKeys 2, ∀ m, lookup 2 k.1 k.2=some m → ∀ b∈bansFor m, ¬Candidate m b) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon := by
  apply original_of_residual
  intro n i k m pos budget idx distinct large missing
  have mem := mem_residual idx distinct large missing
  rcases (show n=1 ∨ n=2 by omega) with rfl|rfl
  · exact one _ mem _ idx
  · exact two _ mem _ idx

/-- Final assembly needs only the two concrete empty-list equalities. -/
theorem original_of_empty_residual (one : residualKeys 1=[]) (two : residualKeys 2=[]) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon :=
  original_of_residual_keys (by simp [one]) (by simp [two])

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_residual_keys
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_empty_residual
