import PolygonDissection.ExteriorReplayParts.Run2P0L0.Census
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Weights
import PolygonDissection.ExteriorOddCensus
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check0
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check1
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check2
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check3
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check4
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check5
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check6
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check7
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check8
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check9
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check10
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check11
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check12
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check13
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check14
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows16
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows17
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows18
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows19
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows20
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows21
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows22
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows23
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows24
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows25
import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddRows26

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok0
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok1
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok2
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok3
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok4
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok5
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok6
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok7
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok8
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok9
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok10
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok11
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok12
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok13
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok14
  · exact OddDual.of_masks (ys:=record.weights) (table:=table) (by rw [masks]; exact WeightMasks.matrix_weights record.model record.weights) ok15
  · exact reject16
  · exact reject17
  · exact reject18
  · exact reject19
  · exact reject20
  · exact reject21
  · exact reject22
  · exact reject23
  · exact reject24
  · exact reject25
  · exact reject26
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L0.excluded
