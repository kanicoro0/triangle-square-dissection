import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLRRRL
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLLRRRR

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLLLRRR : sliceCheck record.model record.weights (.anchor) 2048 1818=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRRLLLRRRL
  · exact B1S2LRRLLLRRRR

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
