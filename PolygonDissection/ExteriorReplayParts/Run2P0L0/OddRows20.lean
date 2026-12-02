import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data20 : List (List Block × Array Nat) := rows20.zip [#[5,5,3,5,3,14,3,14,3],#[8,9,3,8,3,14,3,14,3],#[8,9,3,8,3,14,3,14,3],#[6,6,3,6,3,14,3,14,3]]
theorem reject20 : OddDual.Rejects record.model rows20 := by
  apply OddDual.of_rows (data:=data20) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
