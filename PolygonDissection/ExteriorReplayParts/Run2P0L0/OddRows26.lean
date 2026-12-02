import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data26 : List (List Block × Array Nat) := rows26.zip [#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[0,0,1,0,1,0,1,0,1],#[3,3,1,3,1,3,1,3,1]]
theorem reject26 : OddDual.Rejects record.model rows26 := by
  apply OddDual.of_rows (data:=data26) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
