import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[2,0,4,0,4],#[2,11,4,0,4],#[2,11,4,0,4],#[2,11,4,0,4],#[2,12,4,4,0],#[2,27,4,4,17],#[2,0,4,0,0],#[2,27,4,0,17],#[2,12,4,4,0],#[2,27,4,4,17],#[2,0,4,0,0],#[2,27,4,0,17],#[2,12,4,4,0],#[2,0,4,0,0],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.mixed_rows (data:=data11) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
