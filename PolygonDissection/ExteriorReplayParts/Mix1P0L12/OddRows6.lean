import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddHead
import PolygonDissection.ExteriorSupportParts.Extra1P0L12
import PolygonDissection.ExteriorMixedCensus

namespace PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[2,22,10,20,10],#[10,22,0,21,0],#[0,22,10,21,10]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.mixed_rows (data:=data6) (jobs:=Extra1P0L12.rows.map Prod.fst) prepared
  · decide +kernel
  · decide +kernel
  · intro q h
    apply Extra1P0L12.refuted
    obtain ⟨u,mem,rfl⟩ := List.mem_map.mp h
    exact List.any_eq_true.mpr ⟨u,mem,decide_eq_true rfl⟩

end PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
