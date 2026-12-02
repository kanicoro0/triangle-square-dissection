import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data17 : List (List Block × Array Nat) := rows17.zip [#[2,2,1,2,1,7,1,12,1],#[13,9,1,13,1,7,1,12,1],#[13,9,1,13,1,7,1,12,1],#[5,5,1,5,1,7,1,12,1]]
theorem reject17 : OddDual.Rejects record.model rows17 := by
  apply OddDual.of_rows (data:=data17) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
