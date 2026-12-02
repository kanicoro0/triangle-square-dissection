import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data16 : List (List Block × Array Nat) := rows16.zip [#[2,2,1,2,1,7,1,10,1],#[11,9,1,11,1,7,1,10,1],#[11,9,1,11,1,7,1,10,1],#[6,6,1,6,1,7,1,10,1]]
theorem reject16 : OddDual.Rejects record.model rows16 := by
  apply OddDual.of_rows (data:=data16) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
