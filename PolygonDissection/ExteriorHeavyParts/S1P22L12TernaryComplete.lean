import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryN128Gb490be255b92LocalThinEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p142 bs co (by simp [prior142]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary.no_candidate
