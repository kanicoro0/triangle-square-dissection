import PolygonDissection.ExteriorReplayParts.Run1P17L2.Census
import PolygonDissection.ExteriorOddCensus
namespace PolygonDissection.ExteriorPortWords.Search.Run1P17L2
theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact HeavyS1P17L2.C0To15.rejects
  · exact HeavyS1P17L2.C16To31.rejects
  · exact HeavyS1P17L2.C32To47.rejects
  · exact HeavyS1P17L2.C48To63.rejects
  · exact HeavyS1P17L2.C64To79.rejects
  · exact HeavyS1P17L2.C80To95.rejects
  · exact HeavyS1P17L2.C96To109.rejects
  · intro _ h; exact (List.not_mem_nil h).elim
end PolygonDissection.ExteriorPortWords.Search.Run1P17L2
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P17L2.excluded
