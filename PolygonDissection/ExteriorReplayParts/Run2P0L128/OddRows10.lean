import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[16,16,2,16,2,16,2,16,2],#[35,33,2,29,2,42,2,42,2],#[20,20,2,20,2,20,2,20,2],#[13,13,2,16,2,42,2,16,2],#[20,20,20,20,20,20,20,20,20],#[16,16,16,16,16,16,16,16,16],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,16,20,16,20,16],#[19,19,2,2,20,42,2,2,20],#[18,18,2,2,16,42,2,2,16],#[20,20,2,20,20,20,2,20,20],#[16,16,2,16,16,16,2,16,16],#[36,36,16,15,16,43,16,42,16],#[36,11,16,15,16,43,16,42,16],#[36,11,16,15,16,43,16,42,16],#[36,36,16,15,16,43,16,42,16],#[38,38,2,5,2,44,2,42,2],#[38,11,2,5,2,44,2,42,2],#[38,11,2,5,2,44,2,42,2],#[38,38,2,5,2,44,2,42,2],#[40,40,2,1,2,45,2,42,2],#[40,11,2,1,2,45,2,42,2],#[40,11,2,1,2,45,2,42,2],#[40,40,2,1,2,45,2,42,2]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
