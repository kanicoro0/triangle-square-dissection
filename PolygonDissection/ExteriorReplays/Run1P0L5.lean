import PolygonDissection.ExteriorReplayParts.Run1P0L5.ban0
import PolygonDissection.ExteriorReplayParts.Run1P0L5.ban1
import PolygonDissection.ExteriorReplayParts.Run1P0L5.ban2
import PolygonDissection.ExteriorReplayParts.Run1P0L5.ban3
import PolygonDissection.ExteriorReplayParts.Run1P0L5.ban4

namespace PolygonDissection.ExteriorPortWords.Search.Run1P0L5
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 1 r.profile r.layout = some m) (hb : b ∈ bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  change b ∈ [.half,.anchor,.cut 1,.cut 3,.cut 5] at hb
  simp only [List.mem_cons, List.not_mem_nil] at hb
  rcases hb with rfl|rfl|rfl|rfl|rfl|void
  · exact ban0
  · exact ban1
  · exact ban2
  · exact ban3
  · exact ban4
  · contradiction

end PolygonDissection.ExteriorPortWords.Search.Run1P0L5
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P0L5.excluded
