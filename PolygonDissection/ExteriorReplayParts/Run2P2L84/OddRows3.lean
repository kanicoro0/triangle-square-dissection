import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[14,14,2,6,2,6,2,8,2],#[15,15,3,6,3,6,3,8,3],#[4,1,0,4,0,4,4,4,4],#[1,1,0,1,0,1,1,1,1],#[2,2,2,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[2,2,2,2,2,2,2,2,2],#[16,16,2,7,2,10,2,10,2],#[3,3,3,3,3,3,3,3,3],#[17,17,3,7,3,10,3,10,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
