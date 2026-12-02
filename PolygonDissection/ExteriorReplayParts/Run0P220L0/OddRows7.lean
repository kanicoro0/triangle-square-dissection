import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[5,5,2],#[5,5,2],#[0,1,2],#[0,0,2]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
