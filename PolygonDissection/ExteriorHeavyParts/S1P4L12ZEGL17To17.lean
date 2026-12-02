import PolygonDissection.ExteriorHeavyParts.S1P4L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGL17To17
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c17 : List Block := [⟨10304,1,56832⟩,⟨100008,1,54012⟩,⟨4098,2,3075⟩,⟨16661,1,255⟩]
def covers := [c17]
private def nodes : Array Node := #[.dual ⟨#[0,-1,1,1,-1,0,-1,-1],0⟩,.pivot 14 [(⟨9,14,true⟩,0),(⟨12,14,false⟩,0)]]
private def groups : List PartitionJobs := [(c17,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGL17To17
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.ZEGL17To17.rejects
