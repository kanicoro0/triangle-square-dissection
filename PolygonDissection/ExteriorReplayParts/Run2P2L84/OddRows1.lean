import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[3,3,0,3,0,3,0,3,0],#[2,2,0,2,0,2,0,2,0],#[2,2,0,2,0,2,0,2,0],#[5,5,0,6,0,6,0,7,0],#[3,3,0,3,0,3,0,3,0],#[2,2,0,2,0,2,0,2,0],#[2,2,0,2,0,2,0,2,0],#[5,5,0,6,0,6,0,8,0],#[9,9,0,7,0,10,0,10,0],#[2,2,0,2,0,2,0,2,0],#[11,11,2,4,2,6,12,4,4],#[11,11,2,4,2,6,12,4,4],#[11,11,3,4,3,6,12,4,4],#[11,11,3,4,3,6,12,4,4],#[13,13,2,1,2,6,12,1,1],#[13,13,2,1,2,6,12,1,1],#[13,13,3,1,3,6,12,1,1],#[13,13,3,1,3,6,12,1,1],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[13,13,0,1,0,6,12,1,1],#[11,11,0,4,0,6,12,4,4],#[3,3,0,3,0,3,0,3,0],#[2,2,0,2,0,2,0,2,0]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
