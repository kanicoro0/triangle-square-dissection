import PolygonDissection.ExteriorHeavyParts.S1P24L6EvenComplete
import PolygonDissection.ExteriorReplayParts.Run1P24L6.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run1P24L6

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS1P24L6.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS1P24L6.model_eq.symm.trans hm)
  exact HeavyS1P24L6.Even.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run1P24L6
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P24L6.excluded
