import PolygonDissection.ExteriorHeavyParts.S2P0L183PivotN94Gc66b2a99b8ebEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p95 bs co (by simp [prior95]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots.no_candidate
