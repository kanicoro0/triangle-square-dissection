import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[0,11,2,1,4],#[4,12,2,1,0],#[0,8,2,1,4],#[4,8,2,1,0],#[0,8,2,1,4],#[4,8,2,1,0],#[0,10,2,1,4],#[4,13,2,1,0],#[14,14,4,1,4],#[14,8,4,1,4],#[14,8,4,1,4],#[14,14,4,1,4],#[0,6,2,6,2],#[3,3,2,6,2],#[4,6,2,6,2],#[4,5,2,6,2],#[6,6,2,6,2],#[0,5,2,6,2],#[7,7,2,6,2],#[0,8,2,6,2],#[3,8,2,6,2],#[4,8,2,6,2],#[4,8,2,6,2],#[6,8,2,6,2]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
