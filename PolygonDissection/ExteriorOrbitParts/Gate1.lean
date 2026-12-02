import PolygonDissection.ExteriorOrbitParts.Gate1At0
import PolygonDissection.ExteriorOrbitParts.Gate1At12
import PolygonDissection.ExteriorOrbitParts.Gate1At16
import PolygonDissection.ExteriorOrbitParts.Gate1At20
import PolygonDissection.ExteriorOrbitParts.Gate1At24
import PolygonDissection.ExteriorOrbitParts.Gate1At4
import PolygonDissection.ExteriorOrbitParts.Gate1At8
namespace PolygonDissection.ExteriorPortWords.Search.Gate1
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def inventory : LayoutInventory 1 where
  rows := Gate1Data.rows
  size := by decide +kernel
  tested := by
    intro i
    change Fin 26 at i
    fin_cases i
    · exact Gate1At0.hit0
    · exact Gate1At0.hit1
    · exact Gate1At0.hit2
    · exact Gate1At0.hit3
    · exact Gate1At4.hit4
    · exact Gate1At4.hit5
    · exact Gate1At4.hit6
    · exact Gate1At4.hit7
    · exact Gate1At8.hit8
    · exact Gate1At8.hit9
    · exact Gate1At8.hit10
    · exact Gate1At8.hit11
    · exact Gate1At12.hit12
    · exact Gate1At12.hit13
    · exact Gate1At12.hit14
    · exact Gate1At12.hit15
    · exact Gate1At16.hit16
    · exact Gate1At16.hit17
    · exact Gate1At16.hit18
    · exact Gate1At16.hit19
    · exact Gate1At20.hit20
    · exact Gate1At20.hit21
    · exact Gate1At20.hit22
    · exact Gate1At20.hit23
    · exact Gate1At24.hit24
    · exact Gate1At24.hit25
theorem retained {i k m} (idx : lookup 1 i k=some m) (large : m.vertices.size>12) (d : distinctChords m=true) : (i,k)∈layoutKeys Gate1Data.rows := inventory.mem idx large d
end PolygonDissection.ExteriorPortWords.Search.Gate1
#print axioms PolygonDissection.ExteriorPortWords.Search.Gate1.retained
