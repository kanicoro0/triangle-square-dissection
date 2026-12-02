import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data16 : List (List Block × Array Nat) := rows16.zip [#[4,4,2,4,4],#[27,16,2,18,17],#[0,0,2,0,0],#[0,27,2,4,17],#[0,0,0,0,0],#[4,4,4,4,4],#[4,4,4,4,4],#[0,0,4,0,4],#[4,12,2,2,0],#[0,11,2,2,4],#[4,0,2,0,0],#[4,4,2,4,4],#[24,2,4,24,4],#[24,2,4,24,4],#[10,2,4,6,4],#[10,2,4,18,4],#[24,2,4,24,4],#[24,2,4,24,4],#[27,2,4,6,4],#[27,2,4,18,4],#[24,2,4,24,4],#[24,2,4,24,4],#[27,2,4,6,4],#[27,2,4,18,4]]
theorem reject16 : OddDual.Rejects record.model rows16 := by
  apply OddDual.mixed_rows (data:=data16) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
