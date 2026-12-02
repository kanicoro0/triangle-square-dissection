import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2,3,2],#[0,1,2,3,2],#[0,1,2,3,2],#[0,1,2,3,2],#[0,4,2,3,2],#[0,4,2,3,2],#[0,4,2,3,2],#[0,4,2,3,2],#[0,1,5,3,5],#[0,0,5,3,5],#[0,0,5,3,6],#[0,1,5,3,6]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
