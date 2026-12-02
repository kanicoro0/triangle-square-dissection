import PolygonDissection.ExteriorOrbitParts.Gate2Section0At0
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At1
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At2
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At3
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At4
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At5
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At6
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At7
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At8
import PolygonDissection.ExteriorOrbitParts.Gate2Section0At9
namespace PolygonDissection.ExteriorPortWords.Search.Gate2Sections0
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem hit0 : finiteLayoutGate 2 0 (Gate2FiniteData.rows[0]!)=true := by
  apply finiteGate_of_sections (p:=(recorded 2)[0]!) (by decide +kernel)
  apply section_step Gate2Section0At0.valid
  apply section_step Gate2Section0At1.valid
  apply section_step Gate2Section0At2.valid
  apply section_step Gate2Section0At3.valid
  apply section_step Gate2Section0At4.valid
  apply section_step Gate2Section0At5.valid
  apply section_step Gate2Section0At6.valid
  apply section_step Gate2Section0At7.valid
  apply section_step Gate2Section0At8.valid
  apply section_step Gate2Section0At9.valid
  exact section_end (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.Gate2Sections0
#print axioms PolygonDissection.ExteriorPortWords.Search.Gate2Sections0.hit0
