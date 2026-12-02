import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryComplete
import PolygonDissection.ExteriorReplayParts.Run1P22L12.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run1P22L12

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS1P22L12.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS1P22L12.model_eq.symm.trans hm)
  exact HeavyS1P22L12.Ternary.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run1P22L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P22L12.excluded
