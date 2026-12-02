import PolygonDissection.ExteriorLayoutSections
import PolygonDissection.ExteriorOrbitParts.Gate2FiniteData
namespace PolygonDissection.ExteriorPortWords.Search.Gate2Section0At2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem valid : sectionCheck ((recorded 2)[0]!) Gate2FiniteData.rows[0]! 2 46 35=true := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Gate2Section0At2
#print axioms PolygonDissection.ExteriorPortWords.Search.Gate2Section0At2.valid
