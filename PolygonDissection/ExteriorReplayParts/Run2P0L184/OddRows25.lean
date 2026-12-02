import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data25 : List (List Block × Array Nat) := rows25.zip [#[14,14,4,24,4],#[14,8,4,24,4],#[14,8,4,24,4],#[14,14,4,24,4],#[7,7,2,25,2],#[7,8,2,25,2],#[7,8,2,25,2],#[7,7,2,25,2],#[3,3,2,26,2],#[3,8,2,26,2],#[3,8,2,26,2],#[3,3,2,26,2],#[3,3,2,3,2],#[7,7,2,7,2],#[3,8,2,3,2],#[7,8,2,7,2],#[3,8,2,3,2],#[7,8,2,7,2],#[3,3,2,3,2],#[7,7,2,7,2],#[14,14,4,14,4],#[14,8,4,14,4],#[14,8,4,14,4],#[14,14,4,14,4]]
theorem reject25 : OddDual.Rejects record.model rows25 := by
  apply OddDual.of_rows (data:=data25) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
