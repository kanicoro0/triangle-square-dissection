import PolygonDissection.ExteriorReplayParts.Run2P0L128.Census
import PolygonDissection.ExteriorOddCensus
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows0
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows1
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows2
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows3
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows4
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows5
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows6
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows7
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows8
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows9
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows10
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows11
import PolygonDissection.ExteriorReplayParts.Run2P0L128.OddRows12

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L128
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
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
  · exact reject11
  · exact reject12
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P0L128
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L128.excluded
