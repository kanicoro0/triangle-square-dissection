import PolygonDissection.ExteriorReplayParts.Run0P220L0.Census
import PolygonDissection.ExteriorOddCensus
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows0
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows1
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows2
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows3
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows4
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows5
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows6
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows7
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows8
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows9
import PolygonDissection.ExteriorReplayParts.Run0P220L0.OddRows10

namespace PolygonDissection.ExteriorPortWords.Search.Run0P220L0
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 0 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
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
  · exact reject7
  · exact reject8
  · exact reject9
  · exact reject10
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run0P220L0
#print axioms PolygonDissection.ExteriorPortWords.Search.Run0P220L0.excluded
