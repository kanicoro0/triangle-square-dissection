import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K1
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K4
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K8
import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorHeavyParts.S1P1L12O0To72
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk60
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def rows : List (List Block) := [[⟨672,1,1520⟩,⟨8450,2,6339⟩,⟨23645,1,7475⟩],[⟨288,2,240⟩,⟨8834,1,7619⟩,⟨23645,1,7475⟩],[⟨8192,2,6144⟩,⟨648,1,1484⟩,⟨258,2,195⟩,⟨23669,1,7439⟩],[⟨8840,1,7628⟩,⟨258,2,195⟩,⟨23669,1,7439⟩],[⟨8192,2,6144⟩,⟨264,2,204⟩,⟨642,1,1475⟩,⟨23669,1,7439⟩],[⟨8456,2,6348⟩,⟨642,1,1475⟩,⟨23669,1,7439⟩],[⟨8192,2,6144⟩,⟨906,1,1295⟩,⟨23669,1,7439⟩],[⟨648,1,1484⟩,⟨8450,2,6339⟩,⟨23669,1,7439⟩],[⟨264,2,204⟩,⟨8834,1,7619⟩,⟨23669,1,7439⟩],[⟨8192,2,6144⟩,⟨672,1,1520⟩,⟨23903,1,7664⟩],[⟨8192,2,6144⟩,⟨648,1,1484⟩,⟨23927,1,7628⟩],[⟨8192,2,6144⟩,⟨642,1,1475⟩,⟨23933,1,7619⟩]]
private def partitions : List (RejectedPartition record.model) := [(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c24,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))),(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c22,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))),(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c21,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c22,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c21,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c24,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c25,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c24,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c22,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull ⟨HeavyS1P1L12.O0To72.c42,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c42,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c42,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩))]
theorem rejects : OddDual.Rejects record.model rows :=
  RejectedPartition.rejects_of_rows partitions (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk60
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk60.rejects
