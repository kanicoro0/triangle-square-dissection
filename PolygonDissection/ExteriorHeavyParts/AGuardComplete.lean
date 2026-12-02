import PolygonDissection.ExteriorHeavyParts.AGuardTransfer
import PolygonDissection.ExteriorReplays.Run2P2L90
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b :=
  transfer (fun _ h => Run2P2L90.excluded (r:=HeavyB.record) (by simp [Run2P2L90.records]) HeavyB.model_eq h) hb
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.no_candidate
