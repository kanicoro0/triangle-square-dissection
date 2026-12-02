import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L184
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data17 : List (List Block × Array Nat) := rows17.zip [#[24,2,4,24,4],#[24,2,4,24,4],#[11,2,4,6,4],#[11,2,4,18,4],#[12,2,4,6,0],#[27,2,4,6,0],#[27,2,4,6,0],#[13,2,4,6,0],#[12,2,4,18,0],#[27,2,4,18,0],#[27,2,4,18,0],#[13,2,4,18,0],#[25,4,2,25,2],#[25,4,2,25,2],#[5,4,2,6,2],#[5,4,2,18,2],#[25,4,2,25,2],#[25,4,2,25,2],#[27,4,2,6,2],#[27,4,2,18,2],#[25,4,2,25,2],#[25,4,2,25,2],#[27,4,2,6,2],#[27,4,2,18,2]]
theorem reject17 : OddDual.Rejects record.model rows17 := by
  apply OddDual.mixed_rows (data:=data17) (jobs:=Support2P0L184.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L184.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
