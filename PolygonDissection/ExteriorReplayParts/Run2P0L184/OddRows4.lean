import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[2,12,4,6,0],#[2,8,4,6,0],#[2,8,4,6,0],#[2,13,4,6,0],#[6,6,0,6,0],#[6,6,4,6,4],#[6,8,0,6,0],#[6,8,4,6,4],#[6,8,0,6,0],#[6,8,4,6,4],#[6,6,0,6,0],#[6,6,4,6,4],#[0,11,2,6,4],#[4,12,2,6,0],#[0,8,2,6,4],#[4,8,2,6,0],#[0,8,2,6,4],#[4,8,2,6,0],#[0,10,2,6,4],#[4,13,2,6,0],#[14,14,4,6,4],#[14,8,4,6,4],#[14,8,4,6,4],#[14,14,4,6,4]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
