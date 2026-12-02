-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog32R11
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog32R27
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice16r11 : censusSlice record.model census 16 11=true := slice_halves (by decide) slice32r11 slice32r27
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
