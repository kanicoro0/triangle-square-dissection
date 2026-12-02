import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data10 : List (List Block × Array Nat) := rows10.zip [#[8,1,2],#[8,1,2],#[8,1,2],#[8,1,2]]
theorem reject10 : OddDual.Rejects record.model rows10 := by
  apply OddDual.of_rows (data:=data10) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
