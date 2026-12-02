import PolygonDissection.ExteriorHeavyParts.MapS2P0L183K4
import PolygonDissection.ExteriorPartitionPullback
namespace PolygonDissection.ExteriorPortWords.Search.PullS2P0L183K4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def spec : PartitionPull HeavyS2P0L183.record.model HeavyS2P0L183.record.model where
  toFixedMap := MapS2P0L183K4.map
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.PullS2P0L183K4
