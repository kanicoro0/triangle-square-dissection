import PolygonDissection.ExteriorHeavyParts.S1P14L2GroupedN96G73dd1b6f1c1dEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p101 bs co (by simp [prior101]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped.no_candidate
