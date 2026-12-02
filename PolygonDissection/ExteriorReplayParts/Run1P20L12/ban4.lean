import PolygonDissection.ExteriorReplayParts.Run1P20L12.B4S0
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B4S1
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B4S2
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B4S3

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban4 : ¬Candidate record.model (.cut 5) := by
  apply slices_sound (ys:=record.weights) (n:=4) (by decide)
  intro r
  fin_cases r
  · exact B4S0
  · exact B4S1
  · exact B4S2
  · exact B4S3

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
