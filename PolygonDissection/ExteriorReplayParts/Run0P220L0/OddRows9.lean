import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data9 : List (List Block × Array Nat) := rows9.zip [#[7,0,2],#[7,0,2],#[7,0,2],#[7,0,2]]
theorem reject9 : OddDual.Rejects record.model rows9 := by
  apply OddDual.of_rows (data:=data9) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
