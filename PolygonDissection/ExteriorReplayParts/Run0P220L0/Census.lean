import PolygonDissection.ExteriorReplayParts.Run0P220L0.Tables

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
