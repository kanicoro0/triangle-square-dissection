import PolygonDissection.ExteriorHeavyParts.S2P0L15EvenN64G0b23d3f71713CutEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p80 bs co (by simp [prior80]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.Even.no_candidate
