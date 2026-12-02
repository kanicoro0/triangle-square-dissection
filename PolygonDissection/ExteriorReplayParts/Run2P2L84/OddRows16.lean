import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data16 : List (List Block × Array Nat) := rows16.zip [#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[14,1,2,6,2,8,2,8,2],#[15,1,3,6,3,8,3,8,3],#[2,2,0,2,0,2,0,2,0],#[9,9,0,2,0,8,0,2,0],#[3,3,0,3,0,3,0,3,0],#[3,3,0,3,0,3,0,3,0],#[5,1,0,6,0,8,0,8,0],#[2,2,0,2,0,2,0,2,0],#[9,9,0,3,0,8,0,3,0],#[2,2,2,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[16,16,0,0,2,8,0,0,2],#[17,17,0,0,3,8,0,0,3],#[2,2,0,2,2,2,0,2,2],#[3,3,0,3,3,3,0,3,3]]
theorem reject16 : OddDual.Rejects record.model rows16 := by
  apply OddDual.of_rows (data:=data16) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
