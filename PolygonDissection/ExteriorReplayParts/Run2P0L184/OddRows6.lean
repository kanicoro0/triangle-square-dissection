import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[2,0,4,0,4],#[2,0,4,0,4],#[2,10,4,0,4],#[2,10,4,0,4],#[2,10,4,0,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,0,4,0,0],#[2,27,4,0,19],#[2,13,4,4,0],#[2,27,4,4,19],#[2,0,4,0,0],#[2,27,4,0,19],#[2,13,4,4,0],#[2,27,4,4,19],#[2,0,4,0,0],#[2,13,4,4,0],#[0,0,0,0,0],#[0,0,0,0,0],#[27,17,0,0,19],#[27,17,0,0,19]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.mixed_rows (data:=data6) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
