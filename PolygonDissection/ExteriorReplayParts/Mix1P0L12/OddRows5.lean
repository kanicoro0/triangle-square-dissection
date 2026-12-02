import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddHead
import PolygonDissection.ExteriorSupportParts.Extra1P0L12
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[22,22,0,5,0],#[2,22,22,5,5],#[0,22,22,5,5],#[22,22,0,4,0],#[22,22,2,4,2],#[22,22,10,4,10],#[22,22,2,4,2],#[22,22,10,4,10],#[22,22,0,4,0],#[0,22,2,19,2],#[2,22,0,19,0],#[10,22,2,20,2]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.mixed_rows (data:=data5) (jobs:=Extra1P0L12.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Extra1P0L12.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
