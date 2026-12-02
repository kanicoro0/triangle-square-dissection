import PolygonDissection.ExteriorHeavyParts.S2P0L22GroupedN98Gbcb8b36245faLocalThinEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p99 bs co (by simp [prior99]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped.no_candidate
