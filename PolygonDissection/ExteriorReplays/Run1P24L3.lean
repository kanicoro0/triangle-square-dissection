import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotComplete
import PolygonDissection.ExteriorReplayParts.Run1P24L3.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run1P24L3

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS1P24L3.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS1P24L3.model_eq.symm.trans hm)
  exact HeavyS1P24L3.Pivots.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run1P24L3
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P24L3.excluded
