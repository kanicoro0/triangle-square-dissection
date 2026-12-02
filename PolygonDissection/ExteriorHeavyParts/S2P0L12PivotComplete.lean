import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotN87G71022acc4d5eEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p94 bs co (by simp [prior94]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots.no_candidate
