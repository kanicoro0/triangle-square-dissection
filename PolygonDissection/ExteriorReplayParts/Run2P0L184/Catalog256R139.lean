-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R0
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R1
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R2
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R3
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R4
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R5
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R6
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139D8R7
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice256r139 : censusSlice record.model census 256 139=true := by
  apply census_of_seconds (u:=8) (by decide)
  intro j; fin_cases j
  · exact depth256r139u8s0
  · exact depth256r139u8s1
  · exact depth256r139u8s2
  · exact depth256r139u8s3
  · exact depth256r139u8s4
  · exact depth256r139u8s5
  · exact depth256r139u8s6
  · exact depth256r139u8s7
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
