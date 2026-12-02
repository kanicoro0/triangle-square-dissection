import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data3 : List (List Block × Array Nat) := rows3.zip [#[21,21,16,16,20,3,16,16,20],#[20,20,20,20,20,20,20,20,20],#[16,16,16,16,16,16,16,16,16],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[30,28,20,29,20,3,20,3,20],#[31,28,16,29,16,3,16,3,16],#[20,20,2,20,20,20,2,20,20],#[16,16,2,16,16,16,2,16,16],#[20,20,16,20,16,20,16,20,16],#[16,16,16,16,16,16,16,16,16],#[17,17,2,2,16,3,2,2,16],#[21,21,2,2,20,3,2,2,20],#[16,16,16,16,16,16,16,16,16],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,16,20,16,20,16],#[18,18,16,20,16,3,16,20,16],#[19,19,16,16,20,3,16,16,20],#[20,20,16,20,20,20,16,20,20]]
theorem reject3 : OddDual.Rejects record.model rows3 := by
  apply OddDual.of_rows (data:=data3) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
