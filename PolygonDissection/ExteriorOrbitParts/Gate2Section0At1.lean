import PolygonDissection.ExteriorLayoutSections
import PolygonDissection.ExteriorOrbitParts.Gate2FiniteData
namespace PolygonDissection.ExteriorPortWords.Search.Gate2Section0At1
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem valid : sectionCheck ((recorded 2)[0]!) Gate2FiniteData.rows[0]! 1 23 23=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate2Section0At1
#print axioms PolygonDissection.ExteriorPortWords.Search.Gate2Section0At1.valid
