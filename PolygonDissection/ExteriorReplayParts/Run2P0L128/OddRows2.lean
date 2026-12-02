import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L128
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[18,18,2,7,16,3,2,7,16],#[19,19,2,7,20,3,2,7,20],#[46,11,2,7,16,3,2,7,16],#[46,11,2,7,20,3,2,7,20],#[46,11,2,7,16,3,2,7,16],#[46,11,2,7,20,3,2,7,20],#[17,17,2,7,16,3,2,7,16],#[21,21,2,7,20,3,2,7,20],#[26,26,16,15,16,3,16,3,16],#[26,11,16,15,16,3,16,3,16],#[26,11,16,15,16,3,16,3,16],#[26,26,16,15,16,3,16,3,16],#[20,20,2,20,2,20,2,20,2],#[6,6,2,20,2,3,2,20,2],#[16,16,2,16,2,16,2,16,2],#[16,16,2,16,2,16,2,16,2],#[27,28,2,29,2,3,2,3,2],#[20,20,2,20,2,20,2,20,2],#[6,6,2,16,2,3,2,16,2],#[20,20,16,20,16,20,16,20,16],#[17,17,16,20,16,3,16,20,16],#[16,16,16,16,16,16,16,16,16],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,20,20,16,20,20]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.mixed_rows (data:=data2) (jobs:=Support2P0L128.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L128.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
