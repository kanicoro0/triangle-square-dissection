import PolygonDissection.ExteriorHeavyParts.AGuardComplete
namespace PolygonDissection.ExteriorPortWords.Search.Run2P1L168
def records := [HeavyA.record]
theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyA.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyA.model_eq.symm.trans hm)
  exact HeavyA.Guarded.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P1L168
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P1L168.excluded
