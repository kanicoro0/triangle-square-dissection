-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog4R0
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog4R2
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice2r0 : censusSlice record.model census 2 0=true := slice_halves (by decide) slice4r0 slice4r2
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
