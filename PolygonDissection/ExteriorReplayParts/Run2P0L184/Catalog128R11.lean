-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R11
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog256R139
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice128r11 : censusSlice record.model census 128 11=true := slice_halves (by decide) slice256r11 slice256r139
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
