import PolygonDissection.ExteriorHeavyParts.S2P2L87GroupedN224G2172bb1147abLocalThinEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p233 bs co (by simp [prior233]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped.no_candidate
