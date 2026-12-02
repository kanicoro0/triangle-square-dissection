import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LRLLLL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LRLLLR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRLLL : sliceCheck record.model record.weights (.anchor) 128 10=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRLLLL
  · exact B1S2LRLLLR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
