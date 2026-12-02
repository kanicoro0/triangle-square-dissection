import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data13 : List (List Block × Array Nat) := rows13.zip [#[4,9,2,0,2],#[4,9,2,0,2],#[4,9,2,0,2],#[4,4,2,4,2],#[4,4,2,4,2],#[4,4,2,4,2],#[4,4,2,4,2],#[4,4,2,4,2],#[23,16,2,23,2],#[23,16,2,23,2],#[0,0,2,0,2],#[9,9,2,0,2],#[0,9,2,4,2],#[9,9,2,4,2],#[9,19,2,6,2],#[0,0,2,0,2],#[9,9,2,0,2],#[0,9,2,4,2],#[9,9,2,4,2],#[9,19,2,18,2],#[0,0,2,0,2],#[0,9,2,4,2],#[0,0,0,0,0],#[0,0,0,0,0]]
theorem reject13 : OddDual.Rejects record.model rows13 := by
  apply OddDual.of_rows (data:=data13) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
