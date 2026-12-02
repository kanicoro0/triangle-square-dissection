import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data26 : List (List Block × Array Nat) := rows26.zip [#[3,3,2,3,2],#[7,7,2,7,2],#[3,8,2,3,2],#[7,8,2,7,2],#[3,8,2,3,2],#[7,8,2,7,2],#[3,3,2,3,2],#[7,7,2,7,2],#[14,14,4,14,4],#[14,8,4,14,4],#[14,8,4,14,4],#[14,14,4,14,4],#[4,0,2,0,2],#[4,4,2,4,2],#[2,0,4,0,4],#[2,4,4,4,4],#[2,2,2,2,2],#[2,2,2,2,2],#[2,4,4,4,4],#[2,0,4,0,4],#[2,2,2,2,2],#[2,2,2,2,2],#[4,0,2,0,2],#[4,4,2,4,2]]
theorem reject26 : OddDual.Rejects record.model rows26 := by
  apply OddDual.of_rows (data:=data26) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
