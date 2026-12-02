import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data7 : List (List Block × Array Nat) := rows7.zip [#[18,1,2,17,2],#[4,0,2,17,2],#[7,0,2,17,2],#[19,1,2,17,2],#[19,1,2,17,2],#[4,0,2,17,2],#[5,6,2,6,2],#[5,10,2,6,2],#[5,5,2,5,2],#[5,5,2,5,2],#[10,11,2,12,2],#[6,6,2,6,2]]
theorem reject7 : OddDual.Rejects record.model rows7 := by
  apply OddDual.of_rows (data:=data7) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
