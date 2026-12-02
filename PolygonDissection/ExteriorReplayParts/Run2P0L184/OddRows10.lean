import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[13,13,4,4,0],#[0,0,0,0,0],#[4,4,4,4,4],#[0,10,2,2,4],#[10,10,2,2,4],#[4,13,2,2,0],#[4,27,2,2,19],#[27,17,2,2,19],#[0,27,2,2,19],#[13,13,2,2,0],#[13,17,0,18,0],#[10,17,4,18,4],#[4,0,2,0,0],#[4,4,2,4,4],#[0,0,4,0,4],#[4,4,4,4,4],#[0,10,2,2,4],#[4,13,2,2,0],#[2,4,4,4,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,0,4,0,4]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.mixed_rows (data:=data10) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
