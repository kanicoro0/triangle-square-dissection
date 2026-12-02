import PolygonDissection.ExteriorLayoutSections
import PolygonDissection.ExteriorOrbitParts.Gate2FiniteData
namespace PolygonDissection.ExteriorPortWords.Search.Gate2Section0At8
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem valid : sectionCheck ((recorded 2)[0]!) Gate2FiniteData.rows[0]! 8 195 8=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate2Section0At8
#print axioms PolygonDissection.ExteriorPortWords.Search.Gate2Section0At8.valid
