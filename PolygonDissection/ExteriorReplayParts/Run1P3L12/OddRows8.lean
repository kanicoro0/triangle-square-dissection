import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[6,10,2,5,2],#[2,6,5,6,5],#[2,13,5,6,5],#[2,5,5,5,5],#[2,5,5,5,5],#[2,6,5,6,6],#[2,14,5,5,6],#[6,6,6,6,6],#[5,5,5,5,5],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
