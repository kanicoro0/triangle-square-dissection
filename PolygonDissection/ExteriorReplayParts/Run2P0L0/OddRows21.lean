import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data21 : List (List Block × Array Nat) := rows21.zip [#[2,2,1,2,1,4,1,4,1],#[2,2,1,2,1,4,1,4,1],#[13,9,1,13,1,4,1,4,1],#[11,9,1,11,1,4,1,4,1]]
theorem reject21 : OddDual.Rejects record.model rows21 := by
  apply OddDual.of_rows (data:=data21) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
