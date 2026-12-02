import PolygonDissection.ExteriorReplayParts.Run0P52L0.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRR : sliceCheck record.model record.weights (.anchor) 32 26=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
