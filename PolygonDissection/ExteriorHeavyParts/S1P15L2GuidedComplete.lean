import PolygonDissection.ExteriorHeavyParts.S1P15L2GuidedN64Gca5204ab3bebCut
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p82 bs co (by simp [prior82]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided.no_candidate
