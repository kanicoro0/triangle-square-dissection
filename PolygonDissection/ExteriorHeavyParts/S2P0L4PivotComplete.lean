import PolygonDissection.ExteriorHeavyParts.S2P0L4PivotN75G39ee686cb45aEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p86 bs co (by simp [prior86]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots.no_candidate
