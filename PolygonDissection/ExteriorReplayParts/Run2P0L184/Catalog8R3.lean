-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog16R3
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog16R11
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice8r3 : censusSlice record.model census 8 3=true := slice_halves (by decide) slice16r3 slice16r11
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
