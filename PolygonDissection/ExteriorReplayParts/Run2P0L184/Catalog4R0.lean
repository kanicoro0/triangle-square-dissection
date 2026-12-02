-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog8R0
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog8R4
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice4r0 : censusSlice record.model census 4 0=true := slice_halves (by decide) slice8r0 slice8r4
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
