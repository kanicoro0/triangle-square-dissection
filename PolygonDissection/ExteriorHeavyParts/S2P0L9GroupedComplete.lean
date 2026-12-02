import PolygonDissection.ExteriorHeavyParts.S2P0L9GroupedN32Gdf33a5384969CutEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p43 bs co (by simp [prior43]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.Grouped.no_candidate
