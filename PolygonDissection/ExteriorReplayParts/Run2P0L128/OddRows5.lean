import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L128
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[36,36,16,15,16,37,16,3,16],#[36,11,16,15,16,37,16,3,16],#[36,11,16,15,16,37,16,3,16],#[36,36,16,15,16,37,16,3,16],#[38,38,2,5,2,39,2,3,2],#[38,11,2,5,2,39,2,3,2],#[38,11,2,5,2,39,2,3,2],#[38,38,2,5,2,39,2,3,2],#[40,40,2,1,2,41,2,3,2],#[40,11,2,1,2,41,2,3,2],#[40,11,2,1,2,41,2,3,2],#[40,40,2,1,2,41,2,3,2],#[0,1,2,1,2,42,2,42,2],#[4,4,2,1,2,42,2,42,2],#[0,5,2,5,2,42,2,42,2],#[6,6,2,7,2,42,2,7,2],#[8,8,2,9,2,42,2,42,2],#[6,6,2,7,2,42,2,7,2],#[10,10,2,5,2,42,2,42,2],#[0,11,2,1,2,42,2,42,2],#[4,11,2,1,2,42,2,42,2],#[0,11,2,5,2,42,2,42,2],#[46,11,2,7,2,42,2,7,2],#[12,11,2,9,2,42,2,42,2]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.mixed_rows (data:=data5) (jobs:=Support2P0L128.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L128.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
