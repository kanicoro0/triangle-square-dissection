-- Kernel-checked partition of the original first-block catalog.
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog64R11
import PolygonDissection.ExteriorReplayParts.Run2P0L184.Catalog64R43
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice32r11 : censusSlice record.model census 32 11=true := slice_halves (by decide) slice64r11 slice64r43
end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
