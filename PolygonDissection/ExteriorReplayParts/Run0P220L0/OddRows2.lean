import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead
import PolygonDissection.ExteriorReplayParts.Run0P220L0.Missing2R2B1
import PolygonDissection.ExteriorReplayParts.Run0P220L0.Missing2R3B1

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data2 : List (List Block × Array Nat) := rows2.zip [#[1,1,2],#[0,0,2],#[1,9,2],#[0,9,2]]
def jobs2 : List OddDual.Job := [(rows2[2]!,.anchor),(rows2[3]!,.anchor)]
theorem reject2 : OddDual.Rejects record.model rows2 := by
  apply OddDual.mixed_rows (data:=data2) (jobs:=jobs2) prepared
  · decide +kernel
  · decide +kernel
  · intro q h; simp only [jobs2, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl|rfl
    · exact fallback2R2B1
    · exact fallback2R3B1

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
