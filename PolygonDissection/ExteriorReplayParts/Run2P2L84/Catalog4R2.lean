-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P2L84.Catalog8R2
import PolygonDissection.ExteriorReplayParts.Run2P2L84.Catalog8R6
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice4r2 : censusSlice record.model census 4 2=true := slice_halves (by decide) slice8r2 slice8r6
end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
