import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,1,2,1,2],#[3,3,2,1,2],#[4,1,2,1,2],#[4,5,2,1,2],#[6,6,2,6,2],#[0,5,2,1,2],#[7,7,2,1,2],#[0,8,2,1,2],#[3,8,2,1,2],#[4,8,2,1,2],#[4,8,2,1,2],#[6,8,2,6,2],#[0,8,2,1,2],#[7,8,2,1,2],#[0,8,2,1,2],#[3,8,2,1,2],#[4,8,2,1,2],#[4,8,2,1,2],#[6,8,2,6,2],#[0,8,2,1,2],#[7,8,2,1,2],#[0,1,2,1,2],#[3,3,2,1,2],#[4,1,2,1,2]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
