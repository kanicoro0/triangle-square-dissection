import PolygonDissection.ExteriorOrbitParts.Original2P0Segment0
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment1
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment2
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment3
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment4
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment5
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment6
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment7
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment8
import PolygonDissection.ExteriorOrbitParts.Original2P0Segment9
namespace PolygonDissection.ExteriorPortWords.Search.Original2P0Catalog
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def rows : List (List Model) := [Original2P0Segment0.models,Original2P0Segment1.models,Original2P0Segment2.models,Original2P0Segment3.models,Original2P0Segment4.models,Original2P0Segment5.models,Original2P0Segment6.models,Original2P0Segment7.models,Original2P0Segment8.models,Original2P0Segment9.models]
theorem catalog : modelList ((recorded 2)[0]!)=rows.flatten := by
  apply modelList_of_sections (by decide +kernel)
  intro j
  change Fin 10 at j
  fin_cases j
  · exact Original2P0Segment0.same
  · exact Original2P0Segment1.same
  · exact Original2P0Segment2.same
  · exact Original2P0Segment3.same
  · exact Original2P0Segment4.same
  · exact Original2P0Segment5.same
  · exact Original2P0Segment6.same
  · exact Original2P0Segment7.same
  · exact Original2P0Segment8.same
  · exact Original2P0Segment9.same
theorem hit {k m} (h : rows.flatten[k]?=some m) : lookup 2 0 k=some m :=
  lookup_of_catalog (by decide +kernel) catalog h
end PolygonDissection.ExteriorPortWords.Search.Original2P0Catalog
#print axioms PolygonDissection.ExteriorPortWords.Search.Original2P0Catalog.hit
