import PolygonDissection.ExteriorHeavyParts.S1P6L12GroupedN32G456ac3aff065CutLocal
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p48 bs co (by simp [prior48]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L12.Grouped.no_candidate
