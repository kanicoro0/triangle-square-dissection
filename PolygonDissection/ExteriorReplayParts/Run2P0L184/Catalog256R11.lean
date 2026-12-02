-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Tables
import PolygonDissection.ExteriorCensusSlices
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice256r11 : censusSlice record.model census 256 11=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
