import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[20,21,0,20,0],#[20,21,0,20,0],#[27,21,0,6,19],#[27,21,0,18,19],#[15,2,4,15,4],#[15,2,4,15,4],#[27,2,4,6,19],#[27,2,4,18,19],#[4,0,2,0,0],#[4,27,2,0,19],#[4,4,2,4,4],#[4,4,2,4,4],#[27,16,2,6,19],#[0,0,2,0,0],#[0,27,2,4,19],#[0,0,4,0,4],#[10,10,4,0,4],#[4,4,4,4,4],#[4,4,4,4,4],#[0,0,4,0,0]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.mixed_rows (data:=data8) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
