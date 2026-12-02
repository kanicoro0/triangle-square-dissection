import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT83To84
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c83 : List Block := [⟨20765,1,3315⟩,⟨33824,2,41776⟩]
def c84 : List Block := [⟨21821,1,4035⟩,⟨32768,2,40960⟩]
def covers := [c83,c84]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,1,0,-1,-1],512⟩,.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 8 [(⟨8,9,true⟩,0),(⟨8,13,false⟩,0),(⟨8,15,true⟩,1)],.pivot 12 [(⟨12,14,false⟩,2),(⟨12,14,true⟩,2)]]
private def groups : List PartitionJobs := [(c83,[((.cut 0),3)]),(c84,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT83To84
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT83To84.rejects
