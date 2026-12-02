import PolygonDissection.ExteriorOrbitParts.FinalRefinementExclusions
import PolygonDissection.ExteriorReplayParts.Run2P2L20.Data

namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L20

theorem excluded {r : Record} (hr : r ∈ records) {m b}
    (hm : lookup 2 r.profile r.layout = some m) (hb : b ∈ bansFor m) : ¬Candidate m b := by
  obtain rfl : r = record := List.mem_singleton.mp hr
  exact FinalRefinementExclusions.key20 m hm b hb

end PolygonDissection.ExteriorPortWords.Search.Run2P2L20
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P2L20.excluded
