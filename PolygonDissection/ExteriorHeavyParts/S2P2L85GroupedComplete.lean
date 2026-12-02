import PolygonDissection.ExteriorHeavyParts.S2P2L85GroupedN288G8a0d124c5e20LocalThin
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p300 bs co (by simp [prior300]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped.no_candidate
