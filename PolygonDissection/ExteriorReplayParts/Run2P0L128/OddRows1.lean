import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L128
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[13,13,2,7,2,3,2,7,2],#[14,14,2,9,2,3,2,3,2],#[13,13,2,7,2,3,2,7,2],#[10,10,2,5,2,3,2,3,2],#[0,15,16,15,16,3,16,3,16],#[17,17,16,7,16,3,16,7,16],#[0,11,16,15,16,3,16,3,16],#[46,11,16,7,16,3,16,7,16],#[0,11,16,15,16,3,16,3,16],#[46,11,16,7,16,3,16,7,16],#[0,15,16,15,16,3,16,3,16],#[18,18,16,7,16,3,16,7,16],#[19,19,16,7,20,3,16,7,20],#[46,11,16,7,20,3,16,7,20],#[46,11,16,7,20,3,16,7,20],#[21,21,16,7,20,3,16,7,20],#[22,22,20,9,20,3,20,3,20],#[23,23,16,9,16,3,16,3,16],#[12,11,20,9,20,3,20,3,20],#[12,11,16,9,16,3,16,3,16],#[12,11,20,9,20,3,20,3,20],#[12,11,16,9,16,3,16,3,16],#[24,24,20,9,20,3,20,3,20],#[25,25,16,9,16,3,16,3,16]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.mixed_rows (data:=data1) (jobs:=Support2P0L128.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L128.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
