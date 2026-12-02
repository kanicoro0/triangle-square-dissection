import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B0S2LRLL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B0S2LRLR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B0S2LRL : sliceCheck record.model record.weights (.half) 32 10=true := by
  apply slice_of_halves (by decide)
  · exact B0S2LRLL
  · exact B0S2LRLR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
