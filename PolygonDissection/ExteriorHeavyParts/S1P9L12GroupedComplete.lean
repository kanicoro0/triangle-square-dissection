import PolygonDissection.ExteriorHeavyParts.S1P9L12GroupedN64G5aab750f9de7LocalEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p76 bs co (by simp [prior76]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped.no_candidate
