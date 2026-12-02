import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data18 : List (List Block × Array Nat) := rows18.zip [#[31,31,0,31,0,6,0,10,0],#[28,28,0,12,0,6,0,12,0],#[31,20,0,31,0,6,0,10,0],#[51,20,0,7,0,6,0,10,0],#[31,20,0,31,0,6,0,10,0],#[51,20,0,7,0,6,0,10,0],#[31,31,0,31,0,6,0,10,0],#[9,9,0,1,0,6,0,1,0],#[36,36,2,12,2,6,2,12,2],#[51,20,2,7,2,6,2,10,2],#[51,20,2,7,2,6,2,10,2],#[16,16,2,1,2,6,2,1,2],#[26,26,0,26,0,6,0,10,0],#[28,28,0,12,0,6,0,12,0],#[26,20,0,26,0,6,0,10,0],#[51,20,0,7,0,6,0,10,0],#[26,20,0,26,0,6,0,10,0],#[51,20,0,7,0,6,0,10,0],#[26,26,0,26,0,6,0,10,0],#[9,9,0,1,0,6,0,1,0],#[35,35,3,12,3,6,3,12,3],#[51,20,3,7,3,6,3,10,3],#[51,20,3,7,3,6,3,10,3],#[17,17,3,1,3,6,3,1,3]]
theorem reject18 : OddDual.Rejects record.model rows18 := by
  apply OddDual.mixed_rows (data:=data18) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
