import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data12 : List (List Block × Array Nat) := rows12.zip [#[5,6,2,6,2],#[5,5,2,5,2],#[2,6,5,6,5],#[2,5,5,5,5],#[2,2,2,2,2],#[2,2,2,2,2]]
theorem reject12 : OddDual.Rejects record.model rows12 := by
  apply OddDual.of_rows (data:=data12) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
