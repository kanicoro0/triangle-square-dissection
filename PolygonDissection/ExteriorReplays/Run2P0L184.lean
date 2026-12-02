import PolygonDissection.ExteriorReplayParts.Run2P0L184.Census
import PolygonDissection.ExteriorOddCensus
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows0
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows1
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows2
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows3
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows4
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows5
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows6
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows7
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows8
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows9
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows10
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows11
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows12
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows13
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows14
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows15
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows16
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows17
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows18
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows19
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows20
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows21
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows22
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows23
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows24
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows25
import PolygonDissection.ExteriorReplayParts.Run2P0L184.OddRows26

namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L184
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
  · exact reject21
  · exact reject22
  · exact reject23
  · exact reject24
  · exact reject25
  · exact reject26
  · intro _ h; exact (List.not_mem_nil h).elim

end PolygonDissection.ExteriorPortWords.Search.Run2P0L184
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L184.excluded
