import PolygonDissection.ExteriorReplayParts.Run1P20L12.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLLLRL : sliceCheck record.model record.weights (.anchor) 1024 282=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
