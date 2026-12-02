import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LRLLL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LRLLR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRLL : sliceCheck record.model record.weights (.anchor) 64 10=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRLLL
  · exact B1S2LRLLR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
