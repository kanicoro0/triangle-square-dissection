-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L128.Catalog2R0
import PolygonDissection.ExteriorReplayParts.Run2P0L128.Catalog2R1
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem covered : coversCheck record.model census=true := by
  apply covers_of_slices (n:=2) (by decide)
  intro i; fin_cases i
  · exact slice2r0
  · exact slice2r1
end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
