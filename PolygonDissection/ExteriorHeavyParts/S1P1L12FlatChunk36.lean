import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K1
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K4
import PolygonDissection.ExteriorHeavyParts.PullS1P1L12K8
import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorHeavyParts.S1P1L12O0To72
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk36
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def rows : List (List Block) := [[⟨17032,1,11724⟩,⟨258,2,195⟩,⟨15477,1,11535⟩],[⟨16384,2,10240⟩,⟨264,2,204⟩,⟨642,1,1475⟩,⟨15477,1,11535⟩],[⟨16648,2,10444⟩,⟨642,1,1475⟩,⟨15477,1,11535⟩],[⟨16384,2,10240⟩,⟨906,1,1295⟩,⟨15477,1,11535⟩],[⟨648,1,1484⟩,⟨16642,2,10435⟩,⟨15477,1,11535⟩],[⟨264,2,204⟩,⟨17026,1,11715⟩,⟨15477,1,11535⟩],[⟨16384,2,10240⟩,⟨672,1,1520⟩,⟨15711,1,11760⟩],[⟨16384,2,10240⟩,⟨648,1,1484⟩,⟨15735,1,11724⟩],[⟨16384,2,10240⟩,⟨642,1,1475⟩,⟨15741,1,11715⟩],[⟨11368,2,11580⟩,⟨642,1,1475⟩,⟨20757,1,10495⟩],[⟨672,1,1520⟩,⟨11338,2,11535⟩,⟨20757,1,10495⟩],[⟨648,1,1484⟩,⟨11362,2,11571⟩,⟨20757,1,10495⟩]]
private def partitions : List (RejectedPartition record.model) := [(PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c22,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c21,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c24,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c25,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c24,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c22,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),⟨HeavyS1P1L12.O0To72.c42,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩,(PullS1P1L12K4.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c42,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c42,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K1.spec.pull ⟨HeavyS1P1L12.O0To72.c18,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩),(PullS1P1L12K1.spec.pull (PullS1P1L12K4.spec.pull ⟨HeavyS1P1L12.O0To72.c18,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)),(PullS1P1L12K1.spec.pull (PullS1P1L12K8.spec.pull (PullS1P1L12K8.spec.pull ⟨HeavyS1P1L12.O0To72.c18,HeavyS1P1L12.O0To72.rejects _ (by decide +kernel)⟩)))]
theorem rejects : OddDual.Rejects record.model rows :=
  RejectedPartition.rejects_of_rows partitions (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk36
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.Flat.Chunk36.rejects
