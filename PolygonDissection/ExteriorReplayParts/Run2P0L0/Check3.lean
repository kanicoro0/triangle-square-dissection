import PolygonDissection.ExteriorReplayParts.Run2P0L0.Tables

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ok3 : batch record.model record.weights table rows3=true := by decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
