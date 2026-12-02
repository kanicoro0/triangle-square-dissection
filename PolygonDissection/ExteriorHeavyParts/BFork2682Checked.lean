import PolygonDissection.ExteriorHeavyParts.BFork2682N8R0
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R1
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R2
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R3
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R4
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R5
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R6
import PolygonDissection.ExteriorHeavyParts.BFork2682N8R7
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Fork2682
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem close (childrenClosed : ∀ c∈children, CoverBook.AtBlocks record.model (c::prior)) :
    CoverBook.AtBlocks record.model prior := by
  apply CoverBook.atBlocks_of_slices (p:=pivot) (n:=8) (by unfold pivot CoverBook.Pivot.valid; decide) (by decide) _ childrenClosed
  intro r; fin_cases r
  · exact v8r0
  · exact v8r1
  · exact v8r2
  · exact v8r3
  · exact v8r4
  · exact v8r5
  · exact v8r6
  · exact v8r7
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Fork2682
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Fork2682.close
