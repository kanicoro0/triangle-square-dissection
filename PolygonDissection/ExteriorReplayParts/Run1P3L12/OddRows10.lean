import PolygonDissection.ExteriorReplayParts.Run1P3L12.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run1P3L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[0,0,5,20,5],#[0,1,5,20,5],#[0,1,5,20,5],#[0,0,5,20,5],#[8,0,2,20,2],#[18,1,2,20,2],#[18,1,2,20,2],#[4,0,2,20,2],#[7,0,2,20,2],#[19,1,2,20,2],#[19,1,2,20,2],#[4,0,2,20,2]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run1P3L12
