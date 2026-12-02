import PolygonDissection.ExteriorReplayParts.Mix1P0L12.Census
import PolygonDissection.ExteriorOddCensus
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows0
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows1
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows2
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows3
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows4
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows5
import PolygonDissection.ExteriorReplayParts.Mix1P0L12.OddRows6

namespace PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact reject0
  · exact reject1
  · exact reject2
  · exact reject3
  · exact reject4
  · exact reject5
  · exact reject6
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Mix1P0L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Mix1P0L12.excluded
