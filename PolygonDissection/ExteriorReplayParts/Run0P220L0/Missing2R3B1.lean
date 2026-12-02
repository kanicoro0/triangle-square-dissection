import PolygonDissection.ExteriorReplayParts.Run0P220L0.Weights
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem fallback2R3B1 : OddDual.Job.Refuted record.model (rows2[3]!,.anchor) := by
  have test : WeightMasks.matchCheck record.model record.weights table (rows2[3]!) .anchor=true := by decide +kernel
  intro ps pa len sites
  exact WeightMasks.match_false (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) pa test len sites

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
