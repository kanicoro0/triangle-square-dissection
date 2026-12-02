import PolygonDissection.ExteriorHeavyParts.S2P0L80GroupedN64G26a6354d3a0aCutLocalThinEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p77 bs co (by simp [prior77]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.Grouped.no_candidate
