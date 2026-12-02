import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisComplete
import PolygonDissection.ExteriorReplayParts.Run2P1L28.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P1L28

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P1L28.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P1L28.model_eq.symm.trans hm)
  exact HeavyS2P1L28.GroupedBasis.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P1L28
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P1L28.excluded
