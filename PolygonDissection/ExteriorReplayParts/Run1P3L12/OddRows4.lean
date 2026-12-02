import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[5,6,2,6,2],#[5,10,2,6,2],#[5,5,2,5,2],#[5,5,2,5,2],#[10,11,2,12,2],#[6,6,2,6,2],#[6,10,2,5,2],#[2,6,5,6,5],#[2,13,5,6,5],#[2,5,5,5,5],#[2,5,5,5,5],#[2,6,5,6,6]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
