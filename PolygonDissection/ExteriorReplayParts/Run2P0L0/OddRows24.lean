import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data24 : List (List Block × Array Nat) := rows24.zip [#[0,0,1,0,1,0,1,0,1],#[3,3,1,3,1,3,1,3,1],#[0,0,3,0,3,0,3,0,3],#[3,3,3,3,3,3,3,3,3]]
theorem reject24 : OddDual.Rejects record.model rows24 := by
  apply OddDual.of_rows (data:=data24) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
