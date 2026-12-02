import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K4
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K8
import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorHeavyParts.S1P1L12O0To72
import PolygonDissection.ExteriorHeavyParts.S1P1L12O73To78
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk72
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def rows : List (List Block) := [[⟨704,1,13760⟩,⟨288,2,240⟩,⟨31775,1,13616⟩],[⟨320,2,12480⟩,⟨672,1,1520⟩,⟨31775,1,13616⟩],[⟨704,1,13760⟩,⟨264,2,204⟩,⟨31799,1,13580⟩],[⟨320,2,12480⟩,⟨648,1,1484⟩,⟨31799,1,13580⟩],[⟨704,1,13760⟩,⟨258,2,195⟩,⟨31805,1,13571⟩],[⟨320,2,12480⟩,⟨642,1,1475⟩,⟨31805,1,13571⟩],[⟨672,1,1520⟩,⟨264,2,204⟩,⟨31831,1,1340⟩],[⟨288,2,240⟩,⟨648,1,1484⟩,⟨31831,1,1340⟩],[⟨672,1,1520⟩,⟨258,2,195⟩,⟨31837,1,1331⟩],[⟨288,2,240⟩,⟨642,1,1475⟩,⟨31837,1,1331⟩],[⟨648,1,1484⟩,⟨258,2,195⟩,⟨31861,1,1295⟩],[⟨264,2,204⟩,⟨642,1,1475⟩,⟨31861,1,1295⟩]]
private def partitions : List (RejectedPartition record.model) := [⟨HeavyS1P1L12.O0To72.c72,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,⟨HeavyS1P1L12.O73To78.c73,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c72,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K4.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O73To78.c73,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c72,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O73To78.c73,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩),⟨HeavyS1P1L12.O73To78.c78,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O73To78.c78,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K8.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O73To78.c78,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O73To78.c78,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O73To78.c78,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O73To78.c78,HeavyS1P1L12.O73To78.rejects _ (by decide +kernel)⟩)]
theorem rejects : OddDual.Rejects record.model rows :=
  RejectedPartition.rejects_of_rows partitions (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk72
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk72.rejects
