import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[0,1,2,9,2],#[0,1,2,9,2],#[0,1,2,9,2],#[0,1,2,9,2],#[0,4,2,9,2],#[0,4,2,9,2],#[0,4,2,9,2],#[0,4,2,9,2],#[0,1,5,9,5],#[0,0,5,9,5],#[0,0,5,9,6],#[0,1,5,9,6]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
