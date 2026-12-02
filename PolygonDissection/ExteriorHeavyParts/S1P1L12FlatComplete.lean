import PolygonDissection.ExteriorHeavyParts.S1P1L12FlatCensus
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  apply OddDual.of_census covered _ hb
  unfold census
  repeat' apply OddDual.join
  · exact Chunk0.rejects
  · exact Chunk12.rejects
  · exact Chunk24.rejects
  · exact Chunk36.rejects
  · exact Chunk48.rejects
  · exact Chunk60.rejects
  · exact Chunk72.rejects
  · intro _ h; exact (List.not_mem_nil h).elim
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.no_candidate
