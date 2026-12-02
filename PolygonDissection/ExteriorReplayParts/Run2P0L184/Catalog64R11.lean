-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog128R11
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog128R75
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice64r11 : censusSlice record.model census 64 11=true := slice_halves (by decide) slice128r11 slice128r75
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
