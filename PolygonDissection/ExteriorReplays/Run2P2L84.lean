import PolygonDissection.ExteriorReplayParts.Run2P2L84.Census
import PolygonDissection.ExteriorOddCensus
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows0
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows1
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows2
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows3
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows4
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows5
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows6
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows7
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows8
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows9
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows10
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows11
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows12
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows13
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows14
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows15
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows16
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows17
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows18
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows19
import PolygonDissection.ExteriorReplayParts.Run2P2L84.OddRows20

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L84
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
  · exact reject13
  · exact reject14
  · exact reject15
  · exact reject16
  · exact reject17
  · exact reject18
  · exact reject19
  · exact reject20
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P2L84
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P2L84.excluded
