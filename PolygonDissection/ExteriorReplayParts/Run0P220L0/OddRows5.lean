import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddHead
import PolygonDissection.ExteriorReplayParts.Run0P220L0.Missing5R2B1
import PolygonDissection.ExteriorReplayParts.Run0P220L0.Missing5R3B1

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def data5 : List (List Block × Array Nat) := rows5.zip [#[1,1,5],#[0,0,5],#[1,9,5],#[0,9,5]]
def jobs5 : List OddDual.Job := [(rows5[2]!,.anchor),(rows5[3]!,.anchor)]
theorem reject5 : OddDual.Rejects record.model rows5 := by
  apply OddDual.mixed_rows (data:=data5) (jobs:=jobs5) prepared
  · decide +kernel
  · decide +kernel
  · intro q h; simp only [jobs5, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl|rfl
    · exact fallback5R2B1
    · exact fallback5R3B1

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
