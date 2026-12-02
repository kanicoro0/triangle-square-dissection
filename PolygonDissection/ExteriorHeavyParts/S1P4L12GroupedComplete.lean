import PolygonDissection.ExteriorHeavyParts.S1P4L12GroupedN64Ga05c1b174f60CutEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p91 bs co (by simp [prior91]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.Grouped.no_candidate
