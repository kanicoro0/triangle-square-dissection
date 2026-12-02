import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[0,7,2,3,5],#[0,8,2,3,6],#[0,1,2,3,5],#[0,1,2,3,6],#[0,1,5,3,5],#[0,0,5,3,5],#[0,0,5,3,6],#[0,1,5,3,6],#[0,7,2,3,5],#[0,8,2,3,6],#[0,1,2,3,5],#[0,1,2,3,6]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
