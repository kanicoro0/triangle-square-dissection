import PolygonDissection.ExteriorHeavyParts.S1P24L6EvenN120G0e333a72a5a0CutLocal
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p156 bs co (by simp [prior156]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.Even.no_candidate
