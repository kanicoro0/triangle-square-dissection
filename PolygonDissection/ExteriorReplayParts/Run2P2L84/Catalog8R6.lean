-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P2L84.Tables
import PolygonDissection.ExteriorCensusSlices
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice8r6 : censusSlice record.model census 8 6=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
