import PolygonDissection.ExteriorHeavyParts.BPivotN2654Gb98036cc0d6c
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p2682 bs co (by simp [prior2682]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.no_candidate
