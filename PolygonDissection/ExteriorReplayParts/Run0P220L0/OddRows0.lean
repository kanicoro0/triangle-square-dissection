import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2],#[0,0,2],#[3,4,2],#[1,1,2]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
