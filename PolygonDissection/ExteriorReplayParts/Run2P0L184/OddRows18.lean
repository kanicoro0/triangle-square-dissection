import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data18 : List (List Block × Array Nat) := rows18.zip [#[25,4,2,25,2],#[25,4,2,25,2],#[9,4,2,6,2],#[9,4,2,18,2],#[12,4,2,6,0],#[27,4,2,6,0],#[27,4,2,6,0],#[13,4,2,6,0],#[12,4,2,18,0],#[27,4,2,18,0],#[27,4,2,18,0],#[13,4,2,18,0],#[26,0,2,26,2],#[26,0,2,26,2],#[5,0,2,6,2],#[5,0,2,18,2],#[26,0,2,26,2],#[26,0,2,26,2],#[27,0,2,6,2],#[27,0,2,18,2],#[26,0,2,26,2],#[26,0,2,26,2],#[27,0,2,6,2],#[27,0,2,18,2]]
theorem reject18 : OddDual.Rejects record.model rows18 := by
  apply OddDual.mixed_rows (data:=data18) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
