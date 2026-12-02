import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[16,16,2,23,2,7,2,10,2],#[17,17,3,19,3,7,3,10,3],#[2,2,2,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[24,25,0,25,0,7,0,7,0],#[26,26,0,25,0,7,0,7,0],#[24,27,0,27,0,7,0,7,0],#[28,28,0,10,0,7,0,10,0],#[29,29,0,30,0,7,0,7,0],#[28,28,0,10,0,7,0,10,0],#[31,31,0,27,0,7,0,7,0],#[24,20,0,25,0,7,0,7,0],#[26,20,0,25,0,7,0,7,0],#[24,20,0,27,0,7,0,7,0],#[51,20,0,10,0,7,0,10,0],#[32,20,0,30,0,7,0,7,0],#[51,20,0,10,0,7,0,10,0],#[31,20,0,27,0,7,0,7,0],#[24,20,0,25,0,7,0,7,0],#[26,20,0,25,0,7,0,7,0],#[24,20,0,27,0,7,0,7,0],#[51,20,0,10,0,7,0,10,0]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.mixed_rows (data:=data6) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
