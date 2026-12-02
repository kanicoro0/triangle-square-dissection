import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data24 : List (List Block × Array Nat) := rows24.zip [#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[22,21,0,22,0],#[23,2,4,23,4],#[4,0,2,0,2],#[4,9,2,0,2],#[4,4,2,4,2],#[4,4,2,4,2],#[23,16,2,23,2],#[0,0,2,0,2],#[0,9,2,4,2],#[0,0,0,0,0],#[4,4,4,4,4],#[4,4,4,4,4],#[0,0,4,0,4],#[4,12,2,2,0],#[0,11,2,2,4],#[4,0,2,0,0],#[4,4,2,4,4]]
theorem reject24 : OddDual.Rejects record.model rows24 := by
  apply OddDual.of_rows (data:=data24) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
