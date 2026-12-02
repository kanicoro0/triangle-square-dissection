import PolygonDissection.ExteriorReplayParts.Run2P0L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data19 : List (List Block × Array Nat) := rows19.zip [#[13,9,1,13,1,14,1,14,1],#[11,9,1,11,1,14,1,14,1],#[5,5,1,5,1,14,1,14,1],#[6,6,1,6,1,14,1,14,1]]
theorem reject19 : OddDual.Rejects record.model rows19 := by
  apply OddDual.of_rows (data:=data19) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
