import PolygonDissection.ExteriorRefineSlice
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLL
import PolygonDissection.ExteriorReplayParts.Run1P20L12.B1S2LRRLLR

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLL : sliceCheck record.model record.weights (.anchor) 128 26=true := by
  apply slice_of_halves (by decide)
  · exact B1S2LRRLLL
  · exact B1S2LRRLLR

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
