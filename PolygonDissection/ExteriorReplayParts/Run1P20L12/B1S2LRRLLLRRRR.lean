import PolygonDissection.ExteriorReplayParts.Run1P20L12.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run1P20L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B1S2LRRLLLRRRR : sliceCheck record.model record.weights (.anchor) 4096 3866=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P20L12
