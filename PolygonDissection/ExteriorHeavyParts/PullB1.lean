import PolygonDissection.ExteriorHeavyParts.MapB1
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullB1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyB.record.model HeavyB.record.model where
  toFixedMap := MapB1.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullB1
