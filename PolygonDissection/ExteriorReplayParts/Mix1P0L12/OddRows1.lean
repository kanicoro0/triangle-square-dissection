import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddHead
import PolygonDissection.ExteriorSupportParts.Extra1P0L12
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[22,22,2,3,2],#[2,22,10,4,5],#[10,11,0,3,0],#[10,22,0,4,5],#[0,1,10,3,10],#[22,22,10,3,10],#[7,8,13,3,5],#[22,22,0,3,0],#[0,22,10,4,5],#[7,7,2,3,2],#[7,7,0,3,0],#[7,7,10,3,10]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.mixed_rows (data:=data1) (jobs:=Extra1P0L12.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Extra1P0L12.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
