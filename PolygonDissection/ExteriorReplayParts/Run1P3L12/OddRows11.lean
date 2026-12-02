import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[0,7,2,12,2],#[0,8,2,12,2],#[0,1,2,12,2],#[0,1,2,12,2],#[0,1,2,12,2],#[0,1,2,12,2],#[0,4,2,12,2],#[0,4,2,12,2],#[0,0,5,12,5],#[0,1,5,12,5],#[0,1,5,12,5],#[0,0,5,12,5]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.of_rows (data:=data11) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
