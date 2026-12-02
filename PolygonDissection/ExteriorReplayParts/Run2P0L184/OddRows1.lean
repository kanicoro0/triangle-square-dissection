import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[4,9,2,1,2],#[6,6,2,6,2],#[0,9,2,1,2],#[7,7,2,1,2],#[2,1,4,1,4],#[2,10,4,1,4],#[2,8,4,1,4],#[2,8,4,1,4],#[2,8,4,1,4],#[2,8,4,1,4],#[2,1,4,1,4],#[2,11,4,1,4],#[2,12,4,1,0],#[2,8,4,1,0],#[2,8,4,1,0],#[2,13,4,1,0],#[6,6,0,6,0],#[6,6,4,6,4],#[6,8,0,6,0],#[6,8,4,6,4],#[6,8,0,6,0],#[6,8,4,6,4],#[6,6,0,6,0],#[6,6,4,6,4]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
