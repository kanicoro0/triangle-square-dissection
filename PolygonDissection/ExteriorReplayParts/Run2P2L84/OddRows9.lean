import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[14,1,2,6,2,7,2,7,2],#[15,1,3,6,3,7,3,7,3],#[2,2,0,2,0,2,0,2,0],#[9,9,0,2,0,7,0,2,0],#[3,3,0,3,0,3,0,3,0],#[3,3,0,3,0,3,0,3,0],#[5,1,0,6,0,7,0,7,0],#[2,2,0,2,0,2,0,2,0],#[9,9,0,3,0,7,0,3,0],#[2,2,2,2,2,2,2,2,2],#[3,3,3,3,3,3,3,3,3],#[3,3,3,3,3,3,3,3,3],#[2,2,3,2,3,2,3,2,3],#[16,16,0,0,2,7,0,0,2],#[17,17,0,0,3,7,0,0,3],#[2,2,0,2,2,2,0,2,2],#[3,3,0,3,3,3,0,3,3]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
