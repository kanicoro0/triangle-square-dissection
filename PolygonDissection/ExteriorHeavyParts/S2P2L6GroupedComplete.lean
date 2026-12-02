import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN160Gc6473f76ec4dLocalThin
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p172 bs co (by simp [prior172]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped.no_candidate
