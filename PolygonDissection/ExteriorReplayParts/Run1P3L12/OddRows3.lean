import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[0,7,2,9,5],#[0,8,2,9,6],#[0,1,2,9,5],#[0,1,2,9,6],#[0,1,5,9,5],#[0,0,5,9,5],#[0,0,5,9,6],#[0,1,5,9,6],#[0,7,2,9,5],#[0,8,2,9,6],#[0,1,2,9,5],#[0,1,2,9,6]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
