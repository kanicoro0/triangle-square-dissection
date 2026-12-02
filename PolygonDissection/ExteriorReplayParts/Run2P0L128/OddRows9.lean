import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[20,20,2,20,20,20,2,20,20],#[16,16,2,16,16,16,2,16,16],#[20,20,16,20,16,20,16,20,16],#[16,16,16,16,16,16,16,16,16],#[17,17,2,2,16,42,2,2,16],#[21,21,2,2,20,42,2,2,20],#[16,16,16,16,16,16,16,16,16],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,16,20,16,20,16],#[18,18,16,20,16,42,16,20,16],#[19,19,16,16,20,42,16,16,20],#[20,20,16,20,20,20,16,20,20],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[32,33,20,29,20,42,20,42,20],#[34,33,16,29,16,42,16,42,16],#[20,20,2,20,2,20,2,20,2],#[13,13,2,20,2,42,2,20,2],#[16,16,2,16,2,16,2,16,2]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
