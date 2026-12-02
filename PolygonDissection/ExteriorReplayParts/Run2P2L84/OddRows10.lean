import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[42,42,3,34,3,43,3,7,3],#[42,20,3,34,3,43,3,7,3],#[42,20,3,34,3,43,3,7,3],#[42,42,3,34,3,43,3,7,3],#[44,44,0,27,0,45,0,7,0],#[44,20,0,27,0,45,0,7,0],#[44,20,0,27,0,45,0,7,0],#[44,44,0,27,0,45,0,7,0],#[46,46,0,25,0,47,0,7,0],#[46,20,0,25,0,47,0,7,0],#[46,20,0,25,0,47,0,7,0],#[46,46,0,25,0,47,0,7,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0],#[0,0,0,0,0,0,0,0,0]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
