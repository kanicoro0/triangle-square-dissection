import PolygonDissection.ExteriorReplayParts.Run0P237L0.B2S0
import PolygonDissection.ExteriorReplayParts.Run0P237L0.B2S1

namespace PolygonDissection.ExteriorPortWords.Search.Run0P237L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban2 : ¬Candidate record.model (.cut 1) := by
  apply slices_sound (ys:=record.weights) (n:=2) (by decide)
  intro r
  fin_cases r
  · exact B2S0
  · exact B2S1

end PolygonDissection.ExteriorPortWords.Search.Run0P237L0
