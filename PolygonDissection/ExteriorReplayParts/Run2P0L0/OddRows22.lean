import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data22 : List (List Block × Array Nat) := rows22.zip [#[13,9,1,13,1,4,1,4,1],#[11,9,1,11,1,4,1,4,1],#[5,5,1,5,1,4,1,4,1],#[6,6,1,6,1,4,1,4,1]]
theorem reject22 : OddDual.Rejects record.model rows22 := by
  apply OddDual.of_rows (data:=data22) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
