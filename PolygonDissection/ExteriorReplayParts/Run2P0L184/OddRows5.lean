import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[4,0,2,0,2],#[4,0,2,0,2],#[4,5,2,0,2],#[4,5,2,0,2],#[4,5,2,0,2],#[4,4,2,4,2],#[4,4,2,4,2],#[4,4,2,4,2],#[4,4,2,4,2],#[4,4,2,4,2],#[15,16,2,15,2],#[15,16,2,15,2],#[0,0,2,0,2],#[5,5,2,0,2],#[0,5,2,4,2],#[5,5,2,4,2],#[5,17,2,6,2],#[0,0,2,0,2],#[5,5,2,0,2],#[0,5,2,4,2],#[5,5,2,4,2],#[5,17,2,18,2],#[0,0,2,0,2],#[0,5,2,4,2]]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.of_rows (data:=data5) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
