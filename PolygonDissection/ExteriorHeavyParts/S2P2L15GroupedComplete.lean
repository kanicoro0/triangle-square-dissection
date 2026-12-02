import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN320G6153ee55e501CutLocalThin
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p347 bs co (by simp [prior347]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped.no_candidate
