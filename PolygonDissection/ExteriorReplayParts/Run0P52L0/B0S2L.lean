import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B0S2LL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B0S2LR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B0S2L : sliceCheck record.model record.weights (.half) 8 2=true := by
  apply slice_of_halves (by decide)
  · exact B0S2LL
  · exact B0S2LR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
