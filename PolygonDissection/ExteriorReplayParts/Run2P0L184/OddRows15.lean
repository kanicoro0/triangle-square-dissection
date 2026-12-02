import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data15 : List (List Block × Array Nat) := rows15.zip [#[4,4,2,4,4],#[27,16,2,6,17],#[0,0,2,0,0],#[0,27,2,4,17],#[0,0,0,0,0],#[4,4,4,4,4],#[4,4,4,4,4],#[4,4,4,4,4],#[0,0,4,0,4],#[11,11,4,0,4],#[12,12,4,4,0],#[0,0,4,0,0],#[4,12,2,2,0],#[4,27,2,2,17],#[0,11,2,2,4],#[11,11,2,2,4],#[27,19,2,2,17],#[12,12,2,2,0],#[0,27,2,2,17],#[12,19,0,18,0],#[11,19,4,18,4],#[4,0,2,0,0],#[4,27,2,0,17],#[4,4,2,4,4]]
theorem reject15 : OddDual.Rejects record.model rows15 := by
  apply OddDual.mixed_rows (data:=data15) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
