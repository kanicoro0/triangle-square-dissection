import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[2,2,3,2,3,2,3,2,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[14,14,2,6,2,6,2,7,2],#[15,15,3,6,3,6,3,7,3],#[4,1,0,4,0,4,4,4,4],#[1,1,0,1,0,1,1,1,1],#[2,2,2,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[13,13,0,1,0,6,12,1,1],#[11,11,0,4,0,6,12,4,4],#[3,3,0,3,0,3,0,3,0],#[2,2,0,2,0,2,0,2,0],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[2,2,3,2,3,2,3,2,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3]]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.of_rows (data:=data2) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
