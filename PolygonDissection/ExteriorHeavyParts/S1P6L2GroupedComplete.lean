import PolygonDissection.ExteriorHeavyParts.S1P6L2GroupedN64Gd274f563b91a
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p68 bs co (by simp [prior68]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped.no_candidate
