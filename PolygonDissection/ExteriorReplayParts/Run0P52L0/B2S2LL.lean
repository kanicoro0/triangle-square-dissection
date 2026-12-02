import PolygonDissection.ExteriorReplayParts.Run0P52L0.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run0P52L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B2S2LL : sliceCheck record.model record.weights (.cut 1) 16 2=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P52L0
