import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data1 : List (List Block × Array Nat) := rows1.zip [#[0,0,2],#[0,1,2],#[0,0,2],#[3,4,2]]
theorem reject1 : OddDual.Rejects record.model rows1 := by
  apply OddDual.of_rows (data:=data1) prepared <;> decide +kernel

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
