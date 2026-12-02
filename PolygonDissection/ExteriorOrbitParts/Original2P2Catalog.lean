import PolygonDissection.ExteriorOrbitParts.Original2P2Segment0
import PolygonDissection.ExteriorOrbitParts.Original2P2Segment1
import PolygonDissection.ExteriorOrbitParts.Original2P2Segment2
import PolygonDissection.ExteriorOrbitParts.Original2P2Segment3
namespace PolygonDissection.ExteriorPortWords.Search.Original2P2Catalog
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def rows : List (List Model) := [Original2P2Segment0.models,Original2P2Segment1.models,Original2P2Segment2.models,Original2P2Segment3.models]
theorem catalog : modelList ((recorded 2)[2]!)=rows.flatten := by
  apply modelList_of_sections (by decide +kernel)
  intro j
  change Fin 4 at j
  fin_cases j
  · exact Original2P2Segment0.same
  · exact Original2P2Segment1.same
  · exact Original2P2Segment2.same
  · exact Original2P2Segment3.same
theorem hit {k m} (h : rows.flatten[k]?=some m) : lookup 2 2 k=some m :=
  lookup_of_catalog (by decide +kernel) catalog h
end PolygonDissection.ExteriorPortWords.Search.Original2P2Catalog
#print axioms PolygonDissection.ExteriorPortWords.Search.Original2P2Catalog.hit
