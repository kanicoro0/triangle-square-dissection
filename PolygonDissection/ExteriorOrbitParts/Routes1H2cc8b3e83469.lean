import PolygonDissection.ExteriorOrbitParts.Routes1H2cc8b3e83469At0
import PolygonDissection.ExteriorOrbitParts.Routes1H2cc8b3e83469At12
import PolygonDissection.ExteriorOrbitParts.Routes1H2cc8b3e83469At18
import PolygonDissection.ExteriorOrbitParts.Routes1H2cc8b3e83469At24
import PolygonDissection.ExteriorOrbitParts.Routes1H2cc8b3e83469At6
namespace PolygonDissection.ExteriorPortWords.Search.Routes1H2cc8b3e83469
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem checks (i : Fin Gate1Data.rows.length) :
    indexRow Routes1H2cc8b3e83469Data.known Routes1H2cc8b3e83469Data.seeds Routes1H2cc8b3e83469Data.edges i Gate1Data.rows[i]=true := by
  change Fin 26 at i
  fin_cases i
  · exact Routes1H2cc8b3e83469At0.row0
  · exact Routes1H2cc8b3e83469At0.row1
  · exact Routes1H2cc8b3e83469At0.row2
  · exact Routes1H2cc8b3e83469At0.row3
  · exact Routes1H2cc8b3e83469At0.row4
  · exact Routes1H2cc8b3e83469At0.row5
  · exact Routes1H2cc8b3e83469At6.row6
  · exact Routes1H2cc8b3e83469At6.row7
  · exact Routes1H2cc8b3e83469At6.row8
  · exact Routes1H2cc8b3e83469At6.row9
  · exact Routes1H2cc8b3e83469At6.row10
  · exact Routes1H2cc8b3e83469At6.row11
  · exact Routes1H2cc8b3e83469At12.row12
  · exact Routes1H2cc8b3e83469At12.row13
  · exact Routes1H2cc8b3e83469At12.row14
  · exact Routes1H2cc8b3e83469At12.row15
  · exact Routes1H2cc8b3e83469At12.row16
  · exact Routes1H2cc8b3e83469At12.row17
  · exact Routes1H2cc8b3e83469At18.row18
  · exact Routes1H2cc8b3e83469At18.row19
  · exact Routes1H2cc8b3e83469At18.row20
  · exact Routes1H2cc8b3e83469At18.row21
  · exact Routes1H2cc8b3e83469At18.row22
  · exact Routes1H2cc8b3e83469At18.row23
  · exact Routes1H2cc8b3e83469At24.row24
  · exact Routes1H2cc8b3e83469At24.row25
end PolygonDissection.ExteriorPortWords.Search.Routes1H2cc8b3e83469
#print axioms PolygonDissection.ExteriorPortWords.Search.Routes1H2cc8b3e83469.checks
