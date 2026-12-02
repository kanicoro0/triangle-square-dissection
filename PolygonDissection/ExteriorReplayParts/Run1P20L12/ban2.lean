import PolygonDissection.ExteriorReplayParts.Run1P20L12.B2S0
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B2S1
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B2S2
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B2S3

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban2 : ¬Candidate record.model (.cut 1) := by
  apply slices_sound (ys:=record.weights) (n:=4) (by decide)
  intro r
  fin_cases r
  · exact B2S0
  · exact B2S1
  · exact B2S2
  · exact B2S3

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
