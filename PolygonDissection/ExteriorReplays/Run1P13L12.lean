import PolygonDissection.ExteriorReplayParts.Run1P13L12.Census
import PolygonDissection.ExteriorOddCensus
namespace PolygonDissection.ExteriorPortWords.Search.Run1P13L12
theorem excluded {r : Record} (hr : r∈records) {m b}
    (hm : lookup 1 r.profile r.layout=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain rfl : r=record := List.mem_singleton.mp hr
  obtain rfl := Option.some.inj (model_eq.symm.trans hm)
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact HeavyS1P13L12.C0To7.rejects
  · exact HeavyS1P13L12.C8To15.rejects
  · exact HeavyS1P13L12.C16To23.rejects
  · exact HeavyS1P13L12.C24To31.rejects
  · exact HeavyS1P13L12.C32To39.rejects
  · exact HeavyS1P13L12.C40To41.rejects
  · intro _ h; exact (List.not_mem_nil h).elim
end PolygonDissection.ExteriorPortWords.Search.Run1P13L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Run1P13L12.excluded
