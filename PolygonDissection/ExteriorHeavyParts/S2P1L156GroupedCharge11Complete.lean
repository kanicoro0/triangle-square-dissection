import PolygonDissection.ExteriorHeavyParts.S2P1L156GroupedCharge11N32Gd28d12b61f01ChargeLocalThin
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.GroupedCharge11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p39 bs co (by simp [prior39]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.GroupedCharge11
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.GroupedCharge11.no_candidate
