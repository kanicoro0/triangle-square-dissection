import PolygonDissection.ExteriorReplayParts.Run1P20L12.B3S0
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B3S1
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B3S2
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B3S3

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ban3 : ¬Candidate record.model (.cut 3) := by
  apply slices_sound (ys:=record.weights) (n:=4) (by decide)
  intro r
  fin_cases r
  · exact B3S0
  · exact B3S1
  · exact B3S2
  · exact B3S3

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
