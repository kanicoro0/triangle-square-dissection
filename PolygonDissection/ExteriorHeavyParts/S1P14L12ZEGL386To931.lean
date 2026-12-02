import PolygonDissection.ExteriorHeavyParts.S1P14L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGL386To931
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c386 : List Block := [⟨75808,1,48688⟩,⟨33416,1,29132⟩,⟨4098,2,3075⟩,⟨17749,1,50175⟩]
def c818 : List Block := [⟨106656,1,51312⟩,⟨2568,1,1932⟩,⟨1026,2,771⟩,⟨20821,1,52479⟩]
def c931 : List Block := [⟨75808,1,48688⟩,⟨4808,1,56780⟩,⟨258,2,195⟩,⟨50197,1,25407⟩]
def covers := [c386,c818,c931]
private def nodes : Array Node := #[.palette #[0,1,0,2,3,4,5,5,6,5,7,8,5,8,9,7,8],.dual ⟨#[0,-1,1,0,1,-1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,1,0,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,0,1,1,-1],0⟩]
private def groups : List PartitionJobs := [(c386,[((.cut 0),3)]),(c818,[((.cut 0),4)]),(c931,[((.cut 1),0),(.anchor,1),(.half,2)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGL386To931
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGL386To931.rejects
