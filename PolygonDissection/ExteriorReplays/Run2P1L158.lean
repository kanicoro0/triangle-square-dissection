import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedComplete
import PolygonDissection.ExteriorReplayParts.Run2P1L158.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P1L158

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P1L158.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P1L158.model_eq.symm.trans hm)
  exact HeavyS2P1L158.Grouped.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P1L158
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P1L158.excluded
