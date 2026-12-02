import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B0
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B1
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B2
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B3
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B4
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B5
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B6
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B7
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R0B8
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B0
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B1
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B2
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B3
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B4
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B5
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B6
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B7
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R1B8
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B0
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B1
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B2
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B3
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B4
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B5
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B6
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B7
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R2B8
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B0
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B1
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B2
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B3
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B4
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B5
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B6
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B7
import PolygonDissection.ExteriorReplayParts.Run2P0L0.Check15R3B8

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L0
open WeightMasks
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem ok15 : batch record.model record.weights table rows15=true := by
  apply List.all_eq_true.mpr
  intro bs h
  apply List.all_eq_true.mpr
  intro b hb
  have includes : rows15.all (fun c => (bansFor record.model).all (fun rule => ([(rows15[0]!,.half),(rows15[0]!,.anchor),(rows15[0]!,(.cut 1)),(rows15[0]!,(.cut 3)),(rows15[0]!,(.cut 5)),(rows15[0]!,(.cut 7)),(rows15[0]!,(.cut 9)),(rows15[0]!,(.cut 11)),(rows15[0]!,(.cut 13)),(rows15[1]!,.half),(rows15[1]!,.anchor),(rows15[1]!,(.cut 1)),(rows15[1]!,(.cut 3)),(rows15[1]!,(.cut 5)),(rows15[1]!,(.cut 7)),(rows15[1]!,(.cut 9)),(rows15[1]!,(.cut 11)),(rows15[1]!,(.cut 13)),(rows15[2]!,.half),(rows15[2]!,.anchor),(rows15[2]!,(.cut 1)),(rows15[2]!,(.cut 3)),(rows15[2]!,(.cut 5)),(rows15[2]!,(.cut 7)),(rows15[2]!,(.cut 9)),(rows15[2]!,(.cut 11)),(rows15[2]!,(.cut 13)),(rows15[3]!,.half),(rows15[3]!,.anchor),(rows15[3]!,(.cut 1)),(rows15[3]!,(.cut 3)),(rows15[3]!,(.cut 5)),(rows15[3]!,(.cut 7)),(rows15[3]!,(.cut 9)),(rows15[3]!,(.cut 11)),(rows15[3]!,(.cut 13))] : List (List Block × Ban)).contains (c,rule)))=true := by decide +kernel
  have mem := List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp includes bs h) b hb)
  have ok : ∀ z ∈ ([(rows15[0]!,.half),(rows15[0]!,.anchor),(rows15[0]!,(.cut 1)),(rows15[0]!,(.cut 3)),(rows15[0]!,(.cut 5)),(rows15[0]!,(.cut 7)),(rows15[0]!,(.cut 9)),(rows15[0]!,(.cut 11)),(rows15[0]!,(.cut 13)),(rows15[1]!,.half),(rows15[1]!,.anchor),(rows15[1]!,(.cut 1)),(rows15[1]!,(.cut 3)),(rows15[1]!,(.cut 5)),(rows15[1]!,(.cut 7)),(rows15[1]!,(.cut 9)),(rows15[1]!,(.cut 11)),(rows15[1]!,(.cut 13)),(rows15[2]!,.half),(rows15[2]!,.anchor),(rows15[2]!,(.cut 1)),(rows15[2]!,(.cut 3)),(rows15[2]!,(.cut 5)),(rows15[2]!,(.cut 7)),(rows15[2]!,(.cut 9)),(rows15[2]!,(.cut 11)),(rows15[2]!,(.cut 13)),(rows15[3]!,.half),(rows15[3]!,.anchor),(rows15[3]!,(.cut 1)),(rows15[3]!,(.cut 3)),(rows15[3]!,(.cut 5)),(rows15[3]!,(.cut 7)),(rows15[3]!,(.cut 9)),(rows15[3]!,(.cut 11)),(rows15[3]!,(.cut 13))] : List (List Block × Ban)), matchCheck record.model record.weights table z.1 z.2=true := by
    intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact ok15R0B0
    · exact ok15R0B1
    · exact ok15R0B2
    · exact ok15R0B3
    · exact ok15R0B4
    · exact ok15R0B5
    · exact ok15R0B6
    · exact ok15R0B7
    · exact ok15R0B8
    · exact ok15R1B0
    · exact ok15R1B1
    · exact ok15R1B2
    · exact ok15R1B3
    · exact ok15R1B4
    · exact ok15R1B5
    · exact ok15R1B6
    · exact ok15R1B7
    · exact ok15R1B8
    · exact ok15R2B0
    · exact ok15R2B1
    · exact ok15R2B2
    · exact ok15R2B3
    · exact ok15R2B4
    · exact ok15R2B5
    · exact ok15R2B6
    · exact ok15R2B7
    · exact ok15R2B8
    · exact ok15R3B0
    · exact ok15R3B1
    · exact ok15R3B2
    · exact ok15R3B3
    · exact ok15R3B4
    · exact ok15R3B5
    · exact ok15R3B6
    · exact ok15R3B7
    · exact ok15R3B8
  exact ok (bs,b) mem

end PolygonDissection.ExteriorPortWords.Search.Run2P0L0
