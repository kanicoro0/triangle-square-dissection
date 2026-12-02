import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K1
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K4
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K8
import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorHeavyParts.S1P1L12O0To72
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def rows : List (List Block) := [[⟨8192,2,6144⟩,⟨648,1,1484⟩,⟨19554,2,7475⟩,⟨4373,1,255⟩],[⟨8840,1,7628⟩,⟨19554,2,7475⟩,⟨4373,1,255⟩],[⟨8192,2,6144⟩,⟨20202,1,6399⟩,⟨4373,1,255⟩],[⟨704,1,13760⟩,⟨27690,2,13631⟩,⟨4373,1,255⟩],[⟨672,1,1520⟩,⟨27722,2,1295⟩,⟨4373,1,255⟩],[⟨648,1,1484⟩,⟨27746,2,1331⟩,⟨4373,1,255⟩],[⟨19560,2,7484⟩,⟨642,1,1475⟩,⟨12565,1,6399⟩],[⟨672,1,1520⟩,⟨19530,2,7439⟩,⟨12565,1,6399⟩],[⟨648,1,1484⟩,⟨19554,2,7475⟩,⟨12565,1,6399⟩],[⟨16384,2,10240⟩,⟨672,1,1520⟩,⟨264,2,204⟩,⟨15447,1,11580⟩],[⟨17056,1,11760⟩,⟨264,2,204⟩,⟨15447,1,11580⟩],[⟨16384,2,10240⟩,⟨288,2,240⟩,⟨648,1,1484⟩,⟨15447,1,11580⟩]]
private def partitions : List (RejectedPartition record.model) := [(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c0,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))),(PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c3,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull ⟨HeavyS1P1L12.O0To72.c8,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),⟨HeavyS1P1L12.O0To72.c15,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c2,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c2,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),⟨HeavyS1P1L12.O0To72.c18,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c18,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c18,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),⟨HeavyS1P1L12.O0To72.c21,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,⟨HeavyS1P1L12.O0To72.c22,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c21,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))]
theorem rejects : OddDual.Rejects record.model rows :=
  RejectedPartition.rejects_of_rows partitions (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk12
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk12.rejects
