import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data22 : List (List Block × Array Nat) := rows22.zip [#[14,14,4,24,4],#[14,8,4,24,4],#[14,8,4,24,4],#[14,14,4,24,4],#[7,7,2,25,2],#[7,8,2,25,2],#[7,8,2,25,2],#[7,7,2,25,2],#[3,3,2,26,2],#[3,8,2,26,2],#[3,8,2,26,2],#[3,3,2,26,2],#[4,0,2,0,2],#[4,5,2,0,2],#[4,4,2,4,2],#[4,4,2,4,2],#[15,16,2,15,2],#[0,0,2,0,2],#[0,5,2,4,2],#[2,0,4,0,4],#[2,10,4,0,4],#[2,4,4,4,4],#[2,4,4,4,4],#[2,0,4,0,0]]
theorem reject22 : OddDual.Rejects record.model rows22 := by
  apply OddDual.of_rows (data:=data22) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
