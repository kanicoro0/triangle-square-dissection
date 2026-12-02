import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LRLL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LRLR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRL : sliceCheck record.model record.weights (.anchor) 32 10=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRLL
  · exact B1S2LRLR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
