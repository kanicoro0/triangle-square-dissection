import PolygonDissection.ExteriorHeavyParts.S1P22L2EvenN160G55fc6a685f1eEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p166 bs co (by simp [prior166]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even.no_candidate
