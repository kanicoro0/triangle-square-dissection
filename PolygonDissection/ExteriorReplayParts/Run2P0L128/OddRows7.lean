import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead
import PolygonDissection.ExteriorSupportParts.Support2P0L128
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[19,19,16,7,20,42,16,7,20],#[46,11,16,7,20,42,16,7,20],#[46,11,16,7,20,42,16,7,20],#[21,21,16,7,20,42,16,7,20],#[22,22,20,9,20,42,20,42,20],#[23,23,16,9,16,42,16,42,16],#[12,11,20,9,20,42,20,42,20],#[12,11,16,9,16,42,16,42,16],#[12,11,20,9,20,42,20,42,20],#[12,11,16,9,16,42,16,42,16],#[24,24,20,9,20,42,20,42,20],#[25,25,16,9,16,42,16,42,16],#[18,18,2,7,16,42,2,7,16],#[19,19,2,7,20,42,2,7,20],#[46,11,2,7,16,42,2,7,16],#[46,11,2,7,20,42,2,7,20],#[46,11,2,7,16,42,2,7,16],#[46,11,2,7,20,42,2,7,20],#[17,17,2,7,16,42,2,7,16],#[21,21,2,7,20,42,2,7,20],#[26,26,16,15,16,42,16,42,16],#[26,11,16,15,16,42,16,42,16],#[26,11,16,15,16,42,16,42,16],#[26,26,16,15,16,42,16,42,16]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.mixed_rows (data:=data7) (jobs:=Support2P0L128.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Support2P0L128.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
