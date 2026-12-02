import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[15,16,6,12,6],#[13,2,5,12,5],#[5,6,2,6,6],#[5,5,2,5,5],#[6,6,5,6,5],#[5,5,5,5,5],#[6,13,2,2,5],#[5,14,2,2,6]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
