import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S0
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S1
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S3

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban1 : ¬Candidate record.model (.anchor) := by
  apply slices_sound (ys:=record.weights) (n:=4) (by decide)
  intro r
  fin_cases r
  · exact B1S0
  · exact B1S1
  · exact B1S2
  · exact B1S3

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
