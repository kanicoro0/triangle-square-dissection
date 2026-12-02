import PolygonDissection.ExteriorHeavyParts.S1P24L1GuidedN64G85aaed397d63Cut
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p81 bs co (by simp [prior81]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided.no_candidate
