import PolygonDissection.ExteriorReplayParts.Run0P220L0.Tables

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem masks : table=matrix record.model.leaves.length (signs record.model record.weights) := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
