import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN144Gff53c22f1cdcEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p157 bs co (by simp [prior157]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided.no_candidate
