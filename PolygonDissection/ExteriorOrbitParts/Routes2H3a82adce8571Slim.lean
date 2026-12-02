import Mathlib.Tactic.FinCases
import PolygonDissection.ExteriorOrbitParts.Routes2H3a82adce8571SlimAt0
namespace PolygonDissection.ExteriorPortWords.Search.Routes2H3a82adce8571Slim
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem checks (i : Fin Gate2BareRows.rows.length) :
    indexRow Routes2H3a82adce8571SlimData.known Routes2H3a82adce8571SlimData.seeds Routes2H3a82adce8571SlimData.edges i Gate2BareRows.rows[i]=true := by
  change Fin 3 at i
  fin_cases i
  · exact Routes2H3a82adce8571SlimAt0.row0
  · exact Routes2H3a82adce8571SlimAt0.row1
  · exact Routes2H3a82adce8571SlimAt0.row2
end PolygonDissection.ExteriorPortWords.Search.Routes2H3a82adce8571Slim
#print axioms PolygonDissection.ExteriorPortWords.Search.Routes2H3a82adce8571Slim.checks
