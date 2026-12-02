import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[32,20,2,30,2,7,2,7,2],#[32,20,3,30,3,7,3,7,3],#[32,20,2,30,2,7,2,7,2],#[32,20,3,30,3,7,3,7,3],#[39,39,2,30,2,7,2,7,2],#[40,40,3,30,3,7,3,7,3],#[17,17,0,10,3,7,0,10,3],#[16,16,0,10,2,7,0,10,2],#[51,20,0,10,3,7,0,10,3],#[51,20,0,10,2,7,0,10,2],#[51,20,0,10,3,7,0,10,3],#[51,20,0,10,2,7,0,10,2],#[35,35,0,10,3,7,0,10,3],#[36,36,0,10,2,7,0,10,2],#[41,41,3,34,3,7,3,7,3],#[41,20,3,34,3,7,3,7,3],#[41,20,3,34,3,7,3,7,3],#[41,41,3,34,3,7,3,7,3],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[17,17,3,2,3,7,3,2,3],#[16,16,3,3,2,7,3,3,2],#[2,2,3,2,2,2,3,2,2]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.mixed_rows (data:=data8) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
