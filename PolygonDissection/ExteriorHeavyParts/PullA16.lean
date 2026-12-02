import PolygonDissection.ExteriorHeavyParts.MapA16
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullA16
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyA.record.model HeavyA.record.model where
  toFixedMap := MapA16.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullA16
