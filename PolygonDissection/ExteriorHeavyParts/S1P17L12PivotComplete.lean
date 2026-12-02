import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN80G7a54eaf62d07
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p89 bs co (by simp [prior89]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots.no_candidate
