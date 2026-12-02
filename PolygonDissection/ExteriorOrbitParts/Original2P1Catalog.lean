import PolygonDissection.ExteriorOrbitParts.Original2P1Segment0
import PolygonDissection.ExteriorOrbitParts.Original2P1Segment1
import PolygonDissection.ExteriorOrbitParts.Original2P1Segment2
import PolygonDissection.ExteriorOrbitParts.Original2P1Segment3
namespace PolygonDissection.ExteriorPortWords.Search.Original2P1Catalog
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def rows : List (List Model) := [Original2P1Segment0.models,Original2P1Segment1.models,Original2P1Segment2.models,Original2P1Segment3.models]
theorem catalog : modelList ((recorded 2)[1]!)=rows.flatten := by
  apply modelList_of_sections (by decide +kernel)
  intro j
  change Fin 4 at j
  fin_cases j
  · exact Original2P1Segment0.same
  · exact Original2P1Segment1.same
  · exact Original2P1Segment2.same
  · exact Original2P1Segment3.same
theorem hit {k m} (h : rows.flatten[k]?=some m) : lookup 2 1 k=some m :=
  lookup_of_catalog (by decide +kernel) catalog h
end PolygonDissection.ExteriorPortWords.Search.Original2P1Catalog
#print axioms PolygonDissection.ExteriorPortWords.Search.Original2P1Catalog.hit
