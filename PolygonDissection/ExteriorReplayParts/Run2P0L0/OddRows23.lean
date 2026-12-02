import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data23 : List (List Block × Array Nat) := rows23.zip [#[5,5,3,5,3,4,3,4,3],#[8,9,3,8,3,4,3,4,3],#[8,9,3,8,3,4,3,4,3],#[6,6,3,6,3,4,3,4,3]]
theorem reject23 : OddDual.Rejects record.model rows23 := by
  apply OddDual.of_rows (data:=data23) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
