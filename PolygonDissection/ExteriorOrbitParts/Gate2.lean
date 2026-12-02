import PolygonDissection.ExteriorOrbitParts.Gate2Data
import PolygonDissection.ExteriorOrbitParts.Gate2Finite1
import PolygonDissection.ExteriorOrbitParts.Gate2Finite2
import PolygonDissection.ExteriorOrbitParts.Gate2Sections0
namespace PolygonDissection.ExteriorPortWords.Search.Gate2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def inventory : LayoutInventory 2 where
  rows := Gate2Data.rows
  size := by decide +kernel
  tested := by
    intro i
    change Fin 3 at i
    fin_cases i
    · exact Gate2Sections0.hit0
    · exact Gate2Finite1.hit1
    · exact Gate2Finite2.hit2
theorem retained {i k m} (idx : lookup 2 i k=some m) (large : m.vertices.size>12) (d : distinctChords m=true) : (i,k)∈layoutKeys Gate2Data.rows := inventory.mem idx large d
end PolygonDissection.ExteriorPortWords.Search.Gate2
#print axioms PolygonDissection.ExteriorPortWords.Search.Gate2.retained
