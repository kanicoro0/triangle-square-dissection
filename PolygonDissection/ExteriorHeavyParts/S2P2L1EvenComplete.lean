import PolygonDissection.ExteriorHeavyParts.S2P2L1EvenN96G73dd1b6f1c1d
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p101 bs co (by simp [prior101]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even.no_candidate
