import PolygonDissection.ExteriorReplayParts.Run0P237L0.B1S0
import PolygonDissection.ExteriorReplayParts.Run0P237L0.B1S1

namespace PolygonDissection.ExteriorPortWords.Search.Run0P237L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban1 : ¬Candidate record.model (.anchor) := by
  apply slices_sound (ys:=record.weights) (n:=2) (by decide)
  intro r
  fin_cases r
  · exact B1S0
  · exact B1S1

end PolygonDissection.ExteriorPortWords.Search.Run0P237L0
