import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data8 : List (List Block × Array Nat) := rows8.zip [#[20,20,2,20,2,20,2,20,2],#[6,6,2,20,2,42,2,20,2],#[16,16,2,16,2,16,2,16,2],#[16,16,2,16,2,16,2,16,2],#[27,28,2,29,2,42,2,42,2],#[20,20,2,20,2,20,2,20,2],#[6,6,2,16,2,42,2,16,2],#[20,20,16,20,16,20,16,20,16],#[17,17,16,20,16,42,16,20,16],#[16,16,16,16,16,16,16,16,16],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,20,20,16,20,20],#[21,21,16,16,20,42,16,16,20],#[20,20,20,20,20,20,20,20,20],#[16,16,16,16,16,16,16,16,16],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[30,28,20,29,20,42,20,42,20],#[31,28,16,29,16,42,16,42,16]]
theorem reject8 : OddDual.Rejects record.model rows8 := by
  apply OddDual.of_rows (data:=data8) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
