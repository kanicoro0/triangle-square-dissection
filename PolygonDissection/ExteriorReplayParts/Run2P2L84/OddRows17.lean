import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data17 : List (List Block × Array Nat) := rows17.zip [#[42,42,3,34,3,48,3,8,3],#[42,20,3,34,3,48,3,8,3],#[42,20,3,34,3,48,3,8,3],#[42,42,3,34,3,48,3,8,3],#[44,44,0,27,0,49,0,8,0],#[44,20,0,27,0,49,0,8,0],#[44,20,0,27,0,49,0,8,0],#[44,44,0,27,0,49,0,8,0],#[46,46,0,25,0,50,0,8,0],#[46,20,0,25,0,50,0,8,0],#[46,20,0,25,0,50,0,8,0],#[46,46,0,25,0,50,0,8,0],#[41,41,3,41,3,6,3,10,3],#[35,35,3,12,3,6,3,12,3],#[41,20,3,41,3,6,3,10,3],#[51,20,3,7,3,6,3,10,3],#[41,20,3,41,3,6,3,10,3],#[51,20,3,7,3,6,3,10,3],#[41,41,3,41,3,6,3,10,3],#[17,17,3,1,3,6,3,1,3],#[36,36,2,12,2,6,2,12,2],#[51,20,2,7,2,6,2,10,2],#[51,20,2,7,2,6,2,10,2],#[16,16,2,1,2,6,2,1,2]]
theorem reject17 : OddDual.Rejects record.model rows17 := by
  apply OddDual.mixed_rows (data:=data17) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
