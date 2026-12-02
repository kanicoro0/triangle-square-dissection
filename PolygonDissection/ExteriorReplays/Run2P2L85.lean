import PolygonDissection.ExteriorHeavyParts.S2P2L85GroupedComplete
import PolygonDissection.ExteriorReplayParts.Run2P2L85.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L85

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P2L85.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P2L85.model_eq.symm.trans hm)
  exact HeavyS2P2L85.Grouped.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P2L85
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P2L85.excluded
