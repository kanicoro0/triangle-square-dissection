import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[0,8,2,6,2],#[7,8,2,6,2],#[0,8,2,6,2],#[3,8,2,6,2],#[4,8,2,6,2],#[4,8,2,6,2],#[6,8,2,6,2],#[0,8,2,6,2],#[7,8,2,6,2],#[0,6,2,6,2],#[3,3,2,6,2],#[4,6,2,6,2],#[4,9,2,6,2],#[6,6,2,6,2],#[0,9,2,6,2],#[7,7,2,6,2],#[2,6,4,6,4],#[2,10,4,6,4],#[2,8,4,6,4],#[2,8,4,6,4],#[2,8,4,6,4],#[2,8,4,6,4],#[2,6,4,6,4],#[2,11,4,6,4]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
