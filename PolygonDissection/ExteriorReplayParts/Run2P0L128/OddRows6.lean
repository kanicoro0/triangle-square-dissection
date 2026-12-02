import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L128
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[46,11,2,7,2,42,2,7,2],#[10,11,2,5,2,42,2,42,2],#[0,11,2,1,2,42,2,42,2],#[4,11,2,1,2,42,2,42,2],#[0,11,2,5,2,42,2,42,2],#[46,11,2,7,2,42,2,7,2],#[12,11,2,9,2,42,2,42,2],#[46,11,2,7,2,42,2,7,2],#[10,11,2,5,2,42,2,42,2],#[0,1,2,1,2,42,2,42,2],#[4,4,2,1,2,42,2,42,2],#[0,5,2,5,2,42,2,42,2],#[13,13,2,7,2,42,2,7,2],#[14,14,2,9,2,42,2,42,2],#[13,13,2,7,2,42,2,7,2],#[10,10,2,5,2,42,2,42,2],#[0,15,16,15,16,42,16,42,16],#[17,17,16,7,16,42,16,7,16],#[0,11,16,15,16,42,16,42,16],#[46,11,16,7,16,42,16,7,16],#[0,11,16,15,16,42,16,42,16],#[46,11,16,7,16,42,16,7,16],#[0,15,16,15,16,42,16,42,16],#[18,18,16,7,16,42,16,7,16]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.mixed_rows (data:=data6) (jobs:=Support2P0L128.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L128.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
