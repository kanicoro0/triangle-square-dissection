import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data14 : List (List Block × Array Nat) := rows14.zip [#[32,20,0,30,0,8,0,8,0],#[51,20,0,10,0,8,0,10,0],#[31,20,0,27,0,8,0,8,0],#[24,25,0,25,0,8,0,8,0],#[26,26,0,25,0,8,0,8,0],#[24,27,0,27,0,8,0,8,0],#[9,9,0,10,0,8,0,10,0],#[33,33,0,30,0,8,0,8,0],#[9,9,0,10,0,8,0,10,0],#[31,31,0,27,0,8,0,8,0],#[24,34,3,34,3,8,3,8,3],#[35,35,3,10,3,8,3,10,3],#[24,20,3,34,3,8,3,8,3],#[51,20,3,10,3,8,3,10,3],#[24,20,3,34,3,8,3,8,3],#[51,20,3,10,3,8,3,10,3],#[24,34,3,34,3,8,3,8,3],#[17,17,3,10,3,8,3,10,3],#[16,16,3,10,2,8,3,10,2],#[51,20,3,10,2,8,3,10,2],#[51,20,3,10,2,8,3,10,2],#[36,36,3,10,2,8,3,10,2],#[37,37,2,30,2,8,2,8,2],#[38,38,3,30,3,8,3,8,3]]
theorem reject14 : OddDual.Rejects record.model rows14 := by
  apply OddDual.mixed_rows (data:=data14) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
