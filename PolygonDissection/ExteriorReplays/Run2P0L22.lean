import PolygonDissection.ExteriorHeavyParts.S2P0L22GroupedComplete
import PolygonDissection.ExteriorReplayParts.Run2P0L22.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L22

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P0L22.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P0L22.model_eq.symm.trans hm)
  exact HeavyS2P0L22.Grouped.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P0L22
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L22.excluded
