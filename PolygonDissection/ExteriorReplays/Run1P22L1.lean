import PolygonDissection.ExteriorReplayParts.Run1P22L1.Census
import PolygonDissection.ExteriorOddCensus
namespace PolygonDissection.ExteriorPortWords.Search.Run1P22L1
theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact HeavyS1P22L1.C0To15.rejects
  · exact HeavyS1P22L1.C16To31.rejects
  · exact HeavyS1P22L1.C32To47.rejects
  · exact HeavyS1P22L1.C48To63.rejects
  · exact HeavyS1P22L1.C64To73.rejects
  · intro _ h; exact (List.not_mem_nil h).elim
end PolygonDissection.ExteriorPortWords.Search.Run1P22L1
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P22L1.excluded
