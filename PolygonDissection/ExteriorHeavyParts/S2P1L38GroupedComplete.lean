import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN608Gbac5a08e52a9Empty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p615 bs co (by simp [prior615]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.no_candidate
