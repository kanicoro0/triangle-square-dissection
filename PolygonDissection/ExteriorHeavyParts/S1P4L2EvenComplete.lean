import PolygonDissection.ExteriorHeavyParts.S1P4L2EvenN80Ga002c9c9588fCutEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p113 bs co (by simp [prior113]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even.no_candidate
