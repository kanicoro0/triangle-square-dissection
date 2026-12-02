import PolygonDissection.ExteriorHeavyParts.S2P1L26EvenN96G8ec66fa1f7a7Empty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p106 bs co (by simp [prior106]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even.no_candidate
