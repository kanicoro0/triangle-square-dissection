import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLRRL
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLRRR

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLLLRR : sliceCheck record.model record.weights (.anchor) 1024 794=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRRLLLRRL
  · exact B1S2LRRLLLRRR

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
