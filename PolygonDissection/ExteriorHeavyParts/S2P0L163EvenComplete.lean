import PolygonDissection.ExteriorHeavyParts.S2P0L163EvenN0Ga8ccb3e32126CutEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p30 bs co (by simp [prior30]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.Even.no_candidate
