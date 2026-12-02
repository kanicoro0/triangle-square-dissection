import PolygonDissection.ExteriorHeavyParts.S2P0L163EvenComplete
import PolygonDissection.ExteriorReplayParts.Run2P0L163.Data
namespace PolygonDissection.ExteriorPortWords.Search.Run2P0L163

theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyS2P0L163.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyS2P0L163.model_eq.symm.trans hm)
  exact HeavyS2P0L163.Even.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P0L163
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P0L163.excluded
