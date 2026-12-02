import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B0S2L
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B0S2R

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B0S2 : sliceCheck record.model record.weights (.half) 4 2=true := by
  apply slice_of_halves (by decide)
  · exact B0S2L
  · exact B0S2R

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
