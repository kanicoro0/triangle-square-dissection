import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data19 : List (List Block × Array Nat) := rows19.zip [#[26,0,2,26,2],#[26,0,2,26,2],#[9,0,2,6,2],#[9,0,2,18,2],#[11,0,2,6,4],#[27,0,2,6,4],#[27,0,2,6,4],#[10,0,2,6,4],#[11,0,2,18,4],#[27,0,2,18,4],#[27,0,2,18,4],#[10,0,2,18,4],#[4,0,2,0,2],#[4,5,2,0,2],#[4,4,2,4,2],#[4,4,2,4,2],#[15,16,2,15,2],#[0,0,2,0,2],#[0,5,2,4,2],#[2,0,4,0,4],#[2,10,4,0,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,0,4,0,0]]
theorem reject19 : OddDual.Rejects record.model rows19 := by
  apply OddDual.mixed_rows (data:=data19) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
