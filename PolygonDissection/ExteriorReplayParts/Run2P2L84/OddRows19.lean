import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data19 : List (List Block × Array Nat) := rows19.zip [#[26,26,0,26,0,6,0,6,0],#[31,31,0,31,0,6,0,6,0],#[26,20,0,26,0,6,0,6,0],#[31,20,0,31,0,6,0,6,0],#[26,20,0,26,0,6,0,6,0],#[31,20,0,31,0,6,0,6,0],#[26,26,0,26,0,6,0,6,0],#[31,31,0,31,0,6,0,6,0],#[41,41,3,41,3,6,3,6,3],#[41,20,3,41,3,6,3,6,3],#[41,20,3,41,3,6,3,6,3],#[41,41,3,41,3,6,3,6,3],#[2,2,2,2,2,2,2,2,2],#[7,7,2,7,2,7,2,10,2],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[7,7,3,7,3,7,3,10,3],#[2,2,3,2,3,2,3,2,3],#[2,2,2,2,2,2,2,2,2],#[7,7,2,7,2,7,2,10,2],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[7,7,0,7,0,7,0,10,0],#[2,2,0,2,0,2,0,2,0]]
theorem reject19 : OddDual.Rejects record.model rows19 := by
  apply OddDual.of_rows (data:=data19) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
