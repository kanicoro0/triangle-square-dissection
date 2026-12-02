import PolygonDissection.ExteriorReplayParts.Mix1P0L12.Tables

namespace PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem covered : coversCheck record.model census=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
