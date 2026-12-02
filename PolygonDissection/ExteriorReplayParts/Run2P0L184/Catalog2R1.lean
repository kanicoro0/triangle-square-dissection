-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog4R1
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog4R3
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice2r1 : censusSlice record.model census 2 1=true := slice_halves (by decide) slice4r1 slice4r3
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
