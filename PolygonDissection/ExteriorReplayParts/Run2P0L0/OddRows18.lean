import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data18 : List (List Block × Array Nat) := rows18.zip [#[2,2,1,2,1,14,1,14,1],#[2,2,1,2,1,14,1,14,1],#[13,9,1,13,1,14,1,14,1],#[11,9,1,11,1,14,1,14,1]]
theorem reject18 : OddDual.Rejects record.model rows18 := by
  apply OddDual.of_rows (data:=data18) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
