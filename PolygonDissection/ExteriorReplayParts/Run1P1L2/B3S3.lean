import PolygonDissection.ExteriorReplayParts.Run1P1L2.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run1P1L2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem B3S3 : sliceCheck record.model record.weights (.cut 3) 4 3=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P1L2
