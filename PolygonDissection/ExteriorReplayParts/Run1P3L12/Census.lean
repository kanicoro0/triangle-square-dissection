import PolygonDissection.ExteriorReplayParts.Run1P3L12.Tables

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
