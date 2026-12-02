import PolygonDissection.ExteriorHeavyParts.MapS2P1L2K1
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullS2P1L2K1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyS2P1L2.record.model HeavyS2P1L2.record.model where
  toFixedMap := MapS2P1L2K1.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullS2P1L2K1
