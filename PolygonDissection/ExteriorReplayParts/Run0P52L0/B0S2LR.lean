import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B0S2LRL
import PolygonDissection.ExteriorReplayParts.Run0P52L0.B0S2LRR

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B0S2LR : sliceCheck record.model record.weights (.half) 16 10=true := by
  apply slice_of_halves (by decide)
  · exact B0S2LRL
  · exact B0S2LRR

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
