import PolygonDissection.ExteriorHeavyParts.S1P14L12GroupedN64Gbb16140a39d9CutLocalThinEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p86 bs co (by simp [prior86]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped.no_candidate
