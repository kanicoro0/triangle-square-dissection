import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data25 : List (List Block × Array Nat) := rows25.zip [#[1,1,1,1,1,1,1,1,1],#[1,1,1,1,1,1,1,1,1],#[3,3,3,3,3,3,3,3,3],#[0,0,3,0,3,0,3,0,3]]
theorem reject25 : OddDual.Rejects record.model rows25 := by
  apply OddDual.of_rows (data:=data25) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
