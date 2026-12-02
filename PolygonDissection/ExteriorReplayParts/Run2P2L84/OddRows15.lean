import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data15 : List (List Block × Array Nat) := rows15.zip [#[32,20,2,30,2,8,2,8,2],#[32,20,3,30,3,8,3,8,3],#[32,20,2,30,2,8,2,8,2],#[32,20,3,30,3,8,3,8,3],#[39,39,2,30,2,8,2,8,2],#[40,40,3,30,3,8,3,8,3],#[17,17,0,10,3,8,0,10,3],#[16,16,0,10,2,8,0,10,2],#[51,20,0,10,3,8,0,10,3],#[51,20,0,10,2,8,0,10,2],#[51,20,0,10,3,8,0,10,3],#[51,20,0,10,2,8,0,10,2],#[35,35,0,10,3,8,0,10,3],#[36,36,0,10,2,8,0,10,2],#[41,41,3,34,3,8,3,8,3],#[41,20,3,34,3,8,3,8,3],#[41,20,3,34,3,8,3,8,3],#[41,41,3,34,3,8,3,8,3],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[17,17,3,2,3,8,3,2,3],#[16,16,3,3,2,8,3,3,2],#[2,2,3,2,2,2,3,2,2]]
theorem reject15 : OddDual.Rejects record.model rows15 := by
  apply OddDual.mixed_rows (data:=data15) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
