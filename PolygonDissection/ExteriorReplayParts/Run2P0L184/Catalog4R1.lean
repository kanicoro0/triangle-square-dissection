-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog8R1
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog8R5
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice4r1 : censusSlice record.model census 4 1=true := slice_halves (by decide) slice8r1 slice8r5
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
