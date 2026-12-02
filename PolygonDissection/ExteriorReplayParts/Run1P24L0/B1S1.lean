import PolygonDissection.ExteriorReplayParts.Run1P24L0.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run1P24L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S1 : sliceCheck record.model record.weights (.anchor) 4 1=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P24L0
