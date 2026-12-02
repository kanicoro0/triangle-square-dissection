import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLRL
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLRR

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLLLR : sliceCheck record.model record.weights (.anchor) 512 282=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRRLLLRL
  · exact B1S2LRRLLLRR

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
