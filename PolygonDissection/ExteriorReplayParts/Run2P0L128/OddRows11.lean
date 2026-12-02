import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data11 : List (List Block × Array Nat) := rows11.zip [#[4,4,2,4,2,29,2,29,2],#[10,10,2,10,2,29,2,29,2],#[4,11,2,4,2,29,2,29,2],#[10,11,2,10,2,29,2,29,2],#[4,11,2,4,2,29,2,29,2],#[10,11,2,10,2,29,2,29,2],#[4,4,2,4,2,29,2,29,2],#[10,10,2,10,2,29,2,29,2],#[26,26,16,26,16,29,16,29,16],#[26,11,16,26,16,29,16,29,16],#[26,11,16,26,16,29,16,29,16],#[26,26,16,26,16,29,16,29,16],#[4,4,2,4,2,7,2,7,2],#[10,10,2,10,2,7,2,7,2],#[4,11,2,4,2,7,2,7,2],#[10,11,2,10,2,7,2,7,2],#[4,11,2,4,2,7,2,7,2],#[10,11,2,10,2,7,2,7,2],#[4,4,2,4,2,7,2,7,2],#[10,10,2,10,2,7,2,7,2],#[26,26,16,26,16,7,16,7,16],#[26,11,16,26,16,7,16,7,16],#[26,11,16,26,16,7,16,7,16],#[26,26,16,26,16,7,16,7,16]]
theorem reject11 : OddDual.Rejects record.model rows11 := by
  apply OddDual.of_rows (data:=data11) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
