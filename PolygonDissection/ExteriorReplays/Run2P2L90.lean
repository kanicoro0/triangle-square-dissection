import PolygonDissection.ExteriorHeavyParts.BPivotComplete
namespace PolygonDissection.ExteriorPortWords.Search.Run2P2L90
def records := [HeavyB.record]
theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 2 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=HeavyB.record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (HeavyB.model_eq.symm.trans hm)
  exact HeavyB.Pivots.no_candidate hb
end PolygonDissection.ExteriorPortWords.Search.Run2P2L90
#print axioms PolygonDissection.ExteriorPortWords.Search.Run2P2L90.excluded
