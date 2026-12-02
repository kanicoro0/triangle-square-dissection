import PolygonDissection.ExteriorHeavyParts.S2P0L147GroupedBasisN96G89d67f79a31eCutEmpty
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem no_candidate {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p105 bs co (by simp [prior105]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis.no_candidate
