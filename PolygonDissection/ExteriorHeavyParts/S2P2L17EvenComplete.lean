import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN224Gda96f04fc44dLocalEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p228 bs co (by simp [prior228]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even.no_candidate
