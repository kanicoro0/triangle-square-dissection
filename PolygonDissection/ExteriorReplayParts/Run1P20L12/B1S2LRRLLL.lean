import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLL
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLR

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLLL : sliceCheck record.model record.weights (.anchor) 256 26=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRRLLLL
  · exact B1S2LRRLLLR

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
