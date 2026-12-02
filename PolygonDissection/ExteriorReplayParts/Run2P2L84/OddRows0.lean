import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data0 : List (List Block × Array Nat) := rows0.zip [#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[1,1,2,1,2,1,1,1,1],#[1,1,2,1,2,1,1,1,1],#[1,1,3,1,3,1,1,1,1],#[1,1,3,1,3,1,1,1,1],#[4,1,2,4,2,4,4,4,4],#[4,1,2,4,2,4,4,4,4],#[4,1,3,4,3,4,4,4,4],#[4,1,3,4,3,4,4,4,4],#[3,3,0,3,0,3,0,3,0],#[3,3,0,3,0,3,0,3,0],#[3,3,0,3,0,3,0,3,0]]
theorem reject0 : OddDual.Rejects record.model rows0 := by
  apply OddDual.of_rows (data:=data0) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
