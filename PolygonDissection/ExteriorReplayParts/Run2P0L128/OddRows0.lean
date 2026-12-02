import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L128
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2,1,2,3,2,3,2],#[4,4,2,1,2,3,2,3,2],#[0,5,2,5,2,3,2,3,2],#[6,6,2,7,2,3,2,7,2],#[8,8,2,9,2,3,2,3,2],#[6,6,2,7,2,3,2,7,2],#[10,10,2,5,2,3,2,3,2],#[0,11,2,1,2,3,2,3,2],#[4,11,2,1,2,3,2,3,2],#[0,11,2,5,2,3,2,3,2],#[46,11,2,7,2,3,2,7,2],#[12,11,2,9,2,3,2,3,2],#[46,11,2,7,2,3,2,7,2],#[10,11,2,5,2,3,2,3,2],#[0,11,2,1,2,3,2,3,2],#[4,11,2,1,2,3,2,3,2],#[0,11,2,5,2,3,2,3,2],#[46,11,2,7,2,3,2,7,2],#[12,11,2,9,2,3,2,3,2],#[46,11,2,7,2,3,2,7,2],#[10,11,2,5,2,3,2,3,2],#[0,1,2,1,2,3,2,3,2],#[4,4,2,1,2,3,2,3,2],#[0,5,2,5,2,3,2,3,2]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.mixed_rows (data:=data0) (jobs:=Support2P0L128.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L128.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
