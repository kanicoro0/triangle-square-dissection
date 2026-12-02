import PolygonDissection.ExteriorHeavyParts.S1P14L0GuidedN32G8d5eb9fb8b85Empty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p42 bs co (by simp [prior42]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.Guided.no_candidate
