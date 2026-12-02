-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog8R3
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog8R7
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice4r3 : censusSlice record.model census 4 3=true := slice_halves (by decide) slice8r3 slice8r7
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
