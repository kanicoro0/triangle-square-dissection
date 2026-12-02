import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenComplete
import PolygonDissection.ExteriorReplayParts.Run2P2L17.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L17

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P2L17.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P2L17.model_eq.symm.trans hm)
  exact HeavyS2P2L17.Even.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P2L17
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P2L17.excluded
