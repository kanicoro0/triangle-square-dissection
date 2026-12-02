import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddHead
import PolygonDissection.ExteriorSupportParts.Extra1P0L12
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[0,1,2,14,2],#[0,22,2,4,5],#[2,6,0,14,0],#[22,22,0,14,0],#[15,8,9,14,5],#[22,22,2,14,2],#[2,22,0,4,5],#[10,11,2,14,2],#[10,22,2,4,5],#[2,6,10,14,10],#[22,22,10,14,10],#[15,8,12,14,5]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.mixed_rows (data:=data2) (jobs:=Extra1P0L12.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Extra1P0L12.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
