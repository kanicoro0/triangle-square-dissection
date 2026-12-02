import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K1
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K4
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K8
import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorHeavyParts.S1P1L12O0To72
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def rows : List (List Block) := [[⟨16384,2,10240⟩,⟨11368,2,11580⟩,⟨642,1,1475⟩,⟨4373,1,255⟩],[⟨8192,2,6144⟩,⟨19560,2,7484⟩,⟨642,1,1475⟩,⟨4373,1,255⟩],[⟨27752,2,1340⟩,⟨642,1,1475⟩,⟨4373,1,255⟩],[⟨19560,2,7484⟩,⟨8834,1,7619⟩,⟨4373,1,255⟩],[⟨16384,2,10240⟩,⟨672,1,1520⟩,⟨11338,2,11535⟩,⟨4373,1,255⟩],[⟨17056,1,11760⟩,⟨11338,2,11535⟩,⟨4373,1,255⟩],[⟨16384,2,10240⟩,⟨648,1,1484⟩,⟨11362,2,11571⟩,⟨4373,1,255⟩],[⟨17032,1,11724⟩,⟨11362,2,11571⟩,⟨4373,1,255⟩],[⟨16384,2,10240⟩,⟨12010,1,10495⟩,⟨4373,1,255⟩],[⟨11368,2,11580⟩,⟨17026,1,11715⟩,⟨4373,1,255⟩],[⟨8192,2,6144⟩,⟨672,1,1520⟩,⟨19530,2,7439⟩,⟨4373,1,255⟩],[⟨8864,1,7664⟩,⟨19530,2,7439⟩,⟨4373,1,255⟩]]
private def partitions : List (RejectedPartition record.model) := [⟨HeavyS1P1L12.O0To72.c0,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K1.spec.pull ⟨HeavyS1P1L12.O0To72.c0,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),⟨HeavyS1P1L12.O0To72.c2,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,⟨HeavyS1P1L12.O0To72.c3,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c0,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c3,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c0,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c3,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))),⟨HeavyS1P1L12.O0To72.c8,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K1.spec.pull ⟨HeavyS1P1L12.O0To72.c3,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c0,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c3,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)]
theorem rejects : OddDual.Rejects record.model rows :=
  RejectedPartition.rejects_of_rows partitions (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk0
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk0.rejects
