import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B1S2LR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2L : sliceCheck record.model record.weights (.anchor) 8 2=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LL
  · exact B1S2LR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
