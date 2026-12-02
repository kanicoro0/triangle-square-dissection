import PolygonDissection.ExteriorActualSupply
import PolygonDissection.ExteriorReplayRegistry
import PolygonDissection.ExteriorSmallComplete

namespace PolygonDissection.ExteriorPortWords.Search
open ProblemStatement

/-- Only unregistered, positive, distinct-chord models on more than
twelve sites can contribute an outstanding obligation to the original problem. -/
theorem original_of_residual
    (rest : ∀ (n i k : Nat) (m : Model), 0<n → n≤2 → lookup n i k=some m → distinctChords m=true →
      m.vertices.size > 12 → (i,k)∉keysOf (Registry.checked n) → ∀ b∈bansFor m, ¬Candidate m b) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon := by
  apply original_of_positive_chords
  intro n i k m pos budget idx distinct b hb
  by_cases key : (i,k)∈keysOf (Registry.checked n)
  · exact Registry.excluded key idx hb
  by_cases sm : m.vertices.size≤12
  · exact Small.excluded budget idx sm hb
  exact rest n i k m pos budget idx distinct (by omega) key b hb

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_residual
