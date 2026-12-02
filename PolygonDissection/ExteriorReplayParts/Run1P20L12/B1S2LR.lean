import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRL
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRR

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LR : sliceCheck record.model record.weights (.anchor) 16 10=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRL
  · exact B1S2LRR

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
