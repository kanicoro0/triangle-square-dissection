import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P2L84
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data12 : List (List Block × Array Nat) := rows12.zip [#[51,20,21,1,1,4,4,1,1],#[51,20,3,1,1,4,3,1,1],#[3,3,0,3,3,3,3,3,3],#[2,2,0,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[17,17,3,2,3,6,3,10,3],#[16,16,3,3,2,6,2,10,2],#[51,20,12,1,4,1,1,4,1],#[51,20,21,1,1,4,4,1,1],#[2,2,3,2,2,2,2,2,2],#[16,1,2,22,2,7,2,10,2],#[17,1,3,18,3,7,3,10,3],#[51,20,0,1,1,4,0,1,1],#[51,20,0,1,4,1,0,4,1],#[2,2,2,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[16,1,3,3,2,7,2,10,2],#[2,2,3,2,3,2,3,2,3],#[17,1,3,2,3,7,3,10,3],#[2,2,3,2,2,2,2,2,2]]
theorem reject12 : OddDual.Rejects record.model rows12 := by
  apply OddDual.mixed_rows (data:=data12) (jobs:=Support2P2L84.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P2L84.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
