import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[2,14,5,5,6],#[6,6,6,6,6],#[5,5,5,5,5],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[15,16,6,12,6],#[13,2,5,12,5]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
