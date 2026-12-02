import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[17,1,0,0,3,7,3,10,3],#[16,1,0,0,2,7,2,10,2],#[3,3,0,3,0,3,0,3,0],#[3,3,0,3,0,3,0,3,0],#[3,3,0,3,0,3,0,3,0],#[9,1,0,3,0,7,0,10,0],#[9,9,0,3,0,6,0,10,0],#[2,2,0,2,0,2,0,2,0],#[9,9,0,2,0,6,0,10,0],#[9,1,0,18,0,7,0,10,0],#[2,2,0,2,0,2,0,2,0],#[9,1,0,2,0,7,0,10,0],#[2,2,0,2,0,2,0,2,0],#[9,9,0,19,0,8,0,10,0],#[3,3,0,3,3,3,3,3,3],#[2,2,0,2,2,2,2,2,2],#[17,17,0,0,3,6,3,10,3],#[16,16,0,0,2,6,2,10,2],#[51,20,12,1,4,1,1,4,1],#[51,20,2,1,4,1,2,4,1],#[51,20,12,1,4,1,1,4,1],#[51,20,3,1,4,1,3,4,1],#[51,20,21,1,1,4,4,1,1],#[51,20,2,1,1,4,2,1,1]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.mixed_rows (data:=data11) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
