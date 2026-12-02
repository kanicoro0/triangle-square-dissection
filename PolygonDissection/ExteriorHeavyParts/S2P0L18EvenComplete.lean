import PolygonDissection.ExteriorHeavyParts.S2P0L18EvenN64Gd87d288a142dEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p73 bs co (by simp [prior73]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even.no_candidate
