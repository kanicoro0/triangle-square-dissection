import PolygonDissection.ExteriorHeavyParts.S2P2L1EvenComplete
import PolygonDissection.ExteriorReplayParts.Run2P2L1.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L1

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P2L1.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P2L1.model_eq.symm.trans hm)
  exact HeavyS2P2L1.Even.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P2L1
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P2L1.excluded
