import PolygonDissection.ExteriorReplayParts.Run0P26L0.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run0P26L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S0 : sliceCheck record.model record.weights (.anchor) 4 0=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P26L0
