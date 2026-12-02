import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data4 : List (List Block × Array Nat) := rows4.zip [#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[32,33,20,29,20,3,20,3,20],#[34,33,16,29,16,3,16,3,16],#[20,20,2,20,2,20,2,20,2],#[13,13,2,20,2,3,2,20,2],#[16,16,2,16,2,16,2,16,2],#[16,16,2,16,2,16,2,16,2],#[35,33,2,29,2,3,2,3,2],#[20,20,2,20,2,20,2,20,2],#[13,13,2,16,2,3,2,16,2],#[20,20,20,20,20,20,20,20,20],#[16,16,16,16,16,16,16,16,16],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,16,20,16,20,16],#[19,19,2,2,20,3,2,2,20],#[18,18,2,2,16,3,2,2,16],#[20,20,2,20,20,20,2,20,20],#[16,16,2,16,16,16,2,16,16]]
theorem reject4 : OddDual.Rejects record.model rows4 := by
  apply OddDual.of_rows (data:=data4) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
