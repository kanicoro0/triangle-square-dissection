import PolygonDissection.ExteriorReplayParts.Run1P20L12.B0S0
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B0S1
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B0S2
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B0S3

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban0 : ¬Candidate record.model (.half) := by
  apply slices_sound (ys:=record.weights) (n:=4) (by decide)
  intro r
  fin_cases r
  · exact B0S0
  · exact B0S1
  · exact B0S2
  · exact B0S3

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
