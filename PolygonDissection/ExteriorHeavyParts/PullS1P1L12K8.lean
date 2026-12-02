import PolygonDissection.ExteriorHeavyParts.MapS1P1L12K8
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullS1P1L12K8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyS1P1L12.record.model HeavyS1P1L12.record.model where
  toFixedMap := MapS1P1L12K8.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullS1P1L12K8
