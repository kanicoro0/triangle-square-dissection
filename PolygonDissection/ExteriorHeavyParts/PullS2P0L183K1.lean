import PolygonDissection.ExteriorHeavyParts.MapS2P0L183K1
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullS2P0L183K1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyS2P0L183.record.model HeavyS2P0L183.record.model where
  toFixedMap := MapS2P0L183K1.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullS2P0L183K1
