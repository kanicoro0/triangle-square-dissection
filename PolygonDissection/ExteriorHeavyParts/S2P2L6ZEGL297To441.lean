import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGL297To441
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c297 : List Block := [⟨8256,2,221184⟩,⟨37384,1,187788⟩,⟨17538,1,113475⟩,⟨2357,1,1743⟩]
def c432 : List Block := [⟨704,1,27072⟩,⟨288,2,240⟩,⟨46090,1,126735⟩,⟨18453,1,99903⟩]
def c437 : List Block := [⟨37440,1,191872⟩,⟨1184,1,2928⟩,⟨8200,2,217100⟩,⟨18711,1,112380⟩]
def c441 : List Block := [⟨8256,2,221184⟩,⟨4640,1,3504⟩,⟨33928,1,187212⟩,⟨18711,1,112380⟩]
def covers := [c297,c432,c437,c441]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,4,0,3,4,0,3,1,0,3],.palette #[0,0,0,1,0,2,3,4,5,6,4,5,6,1,0,3],.palette #[0,0,0,1,0,2,3,2,0,4,2,0,4,1,0,3],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 7 [(⟨7,10,false⟩,2),(⟨7,13,true⟩,4),(⟨7,15,false⟩,4)],.dual ⟨#[-1,-1,0,1,0,1,0,0,0],0⟩,.dual ⟨#[1,-1,0,0,-1,1,-1,-1,-1],0⟩,.dual ⟨#[-1,1,0,0,-1,1,-1,-1,-1],0⟩,.pivot 15 [(⟨0,15,false⟩,7),(⟨1,15,true⟩,7),(⟨2,15,false⟩,8),(⟨3,15,true⟩,8),(⟨9,15,true⟩,8),(⟨10,15,false⟩,8)],.pivot 13 [(⟨8,13,false⟩,9),(⟨11,13,true⟩,9)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩]
private def groups : List PartitionJobs := [(c297,[((.cut 0),6)]),(c432,[((.cut 0),10)]),(c437,[((.cut 1),0),((.cut 13),1),((.cut 3),2),(.anchor,3),(.half,5)]),(c441,[((.cut 0),11)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGL297To441
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGL297To441.rejects
