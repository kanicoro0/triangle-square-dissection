import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data12 : List (List Block × Array Nat) := rows12.zip [#[20,20,2,20,2,20,2,20,2],#[16,16,2,16,2,16,2,16,2],#[20,20,16,20,16,20,16,20,16],#[16,16,16,16,16,16,16,16,16],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[16,16,16,16,16,16,16,16,16],#[20,20,16,20,16,20,16,20,16],#[2,2,2,2,2,2,2,2,2],#[2,2,2,2,2,2,2,2,2],#[20,20,2,20,2,20,2,20,2],#[16,16,2,16,2,16,2,16,2]]
theorem reject12 : OddDual.Rejects record.model rows12 := by
  apply OddDual.of_rows (data:=data12) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
