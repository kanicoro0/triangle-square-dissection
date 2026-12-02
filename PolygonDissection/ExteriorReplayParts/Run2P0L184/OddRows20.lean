import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data20 : List (List Block × Array Nat) := rows20.zip [#[2,13,4,4,0],#[0,0,0,0,0],#[4,4,4,4,4],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[2,2,2,2,2],#[20,21,0,20,0],#[15,2,4,15,4],#[4,0,2,0,0],#[4,4,2,4,4],#[0,0,4,0,4],#[4,4,4,4,4],#[0,10,2,2,4],#[4,13,2,2,0],#[2,4,4,4,4],#[2,4,4,4,4],#[2,0,4,0,4],#[2,11,4,0,4],#[2,12,4,4,0],#[2,0,4,0,0]]
theorem reject20 : OddDual.Rejects record.model rows20 := by
  apply OddDual.of_rows (data:=data20) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
