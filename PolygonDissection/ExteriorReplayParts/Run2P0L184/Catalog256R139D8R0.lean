-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Tables
import PolygonDissection.ExteriorCensusDepth
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem depth256r139u8s0 : secondSlice record.model census 256 139 8 0=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
