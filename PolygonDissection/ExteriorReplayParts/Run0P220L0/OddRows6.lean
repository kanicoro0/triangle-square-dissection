import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[0,1,2],#[0,0,2],#[5,1,2],#[5,0,2]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
