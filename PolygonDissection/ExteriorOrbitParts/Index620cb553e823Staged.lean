import PolygonDissection.ExteriorOrbitParts.Index620cb553e823P1CoveredGate
import PolygonDissection.ExteriorOrbitParts.Index620cb553e823P2CoveredGate
namespace PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Staged
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open ProblemStatement
theorem original_of_pending (p : ∀ k∈Index620cb553e823P1.pending, IndexedExclusion 1 k)
    (q : ∀ k∈Index620cb553e823P2.pending, IndexedExclusion 2 k) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon :=
  original_of_orbit_seeds Index620cb553e823P1CoveredGate.covered Index620cb553e823P2CoveredGate.covered
    (Index620cb553e823P1.roots p) (Index620cb553e823P2.roots q)
end PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Staged
#print axioms PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Staged.original_of_pending
