import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN480Gd47ed1e408d3LocalEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p503 bs co (by simp [prior503]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped.no_candidate
