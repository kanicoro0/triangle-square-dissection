import PolygonDissection.ExteriorHeavyParts.MapB2
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullB2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyB.record.model HeavyB.record.model where
  toFixedMap := MapB2.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullB2
