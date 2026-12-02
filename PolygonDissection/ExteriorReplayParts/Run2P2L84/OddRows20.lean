import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data20 : List (List Block × Array Nat) := rows20.zip [#[3,3,3,3,3,3,3,3,3],#[7,7,3,7,3,7,3,10,3],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[7,7,0,7,0,7,0,10,0],#[3,3,0,3,0,3,0,3,0],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[2,2,0,2,0,2,0,2,0],#[3,3,0,3,0,3,0,3,0]]
theorem reject20 : OddDual.Rejects record.model rows20 := by
  apply OddDual.of_rows (data:=data20) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
