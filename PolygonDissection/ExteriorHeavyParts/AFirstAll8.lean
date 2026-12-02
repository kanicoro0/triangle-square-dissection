import PolygonDissection.ExteriorHeavyParts.AFirstS8R0
import PolygonDissection.ExteriorHeavyParts.AFirstS8R1
import PolygonDissection.ExteriorHeavyParts.AFirstS8R2
import PolygonDissection.ExteriorHeavyParts.AFirstS8R3
import PolygonDissection.ExteriorHeavyParts.AFirstS8R4
import PolygonDissection.ExteriorHeavyParts.AFirstS8R5
import PolygonDissection.ExteriorHeavyParts.AFirstS8R6
import PolygonDissection.ExteriorHeavyParts.AFirstS8R7
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.First
theorem complete {c} (ad : blockAt record.model c.bits=some c)
    (choice : possible record.model.leaves.length (fullMask record.model.vertices.size) [] c=true) :
    c∈blocks := by
  apply CoverBook.catalog_complete (n:=8) (by decide) _ ad choice
  intro i
  fin_cases i
  · exact part8r0
  · exact part8r1
  · exact part8r2
  · exact part8r3
  · exact part8r4
  · exact part8r5
  · exact part8r6
  · exact part8r7
end PolygonDissection.ExteriorPortWords.Search.HeavyA.First
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.First.complete
