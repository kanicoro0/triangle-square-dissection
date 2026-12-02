import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotComplete
import PolygonDissection.ExteriorReplayParts.Run2P0L12.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L12

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P0L12.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P0L12.model_eq.symm.trans hm)
  exact HeavyS2P0L12.Pivots.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P0L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L12.excluded
