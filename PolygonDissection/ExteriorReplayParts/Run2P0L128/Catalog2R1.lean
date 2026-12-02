-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L128.Tables
import PolygonDissection.ExteriorCensusSlices
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice2r1 : censusSlice record.model census 2 1=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
