import PolygonDissection.ExteriorHeavyParts.MapAB6
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullAB6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyA.record.model HeavyB.record.model where
  toFixedMap := MapAB6.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullAB6
