import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data6 : List (List Block × Array Nat) := rows6.zip [#[5,6,2,6,6],#[5,5,2,5,5],#[6,6,5,6,5],#[5,5,5,5,5],#[6,13,2,2,5],#[5,14,2,2,6],#[0,0,5,17,5],#[0,1,5,17,5],#[0,1,5,17,5],#[0,0,5,17,5],#[8,0,2,17,2],#[18,1,2,17,2]]
theorem reject6 : OddDual.Rejects record.model rows6 := by
  apply OddDual.of_rows (data:=data6) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
