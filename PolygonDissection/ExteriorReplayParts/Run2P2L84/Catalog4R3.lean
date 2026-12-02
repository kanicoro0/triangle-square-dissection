-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P2L84.Tables
import PolygonDissection.ExteriorCensusSlices
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice4r3 : censusSlice record.model census 4 3=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
