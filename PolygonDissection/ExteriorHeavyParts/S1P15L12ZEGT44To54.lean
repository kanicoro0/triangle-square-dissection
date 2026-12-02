import PolygonDissection.ExteriorHeavyParts.S1P15L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGT44To54
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c44 : List Block := [⟨1290,2,975⟩,⟨25120,1,31152⟩]
def c45 : List Block := [⟨1346,2,50115⟩,⟨4117,1,3135⟩]
def c47 : List Block := [⟨4117,1,3135⟩,⟨16642,2,24771⟩]
def c48 : List Block := [⟨4117,1,3135⟩,⟨17410,2,25347⟩]
def c49 : List Block := [⟨4117,1,3135⟩,⟨17674,2,25551⟩]
def c51 : List Block := [⟨4375,1,3324⟩,⟨17416,2,25356⟩]
def c53 : List Block := [⟨5143,1,3900⟩,⟨16648,2,24780⟩]
def c54 : List Block := [⟨5407,1,4080⟩,⟨16384,2,24576⟩]
def covers := [c44,c45,c47,c48,c49,c51,c53,c54]
private def nodes : Array Node := #[.palette #[6,10,6,10,6,14,6,6,10,9,10,6,6,14,14,6],.palette #[4,1,4,5,4,5,6,15,6,15,6,15,12,15,15,15],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,2),(⟨5,10,false⟩,2)],.palette #[2,1,2,15,12,15,6,15,6,15,6,15,12,15,15,15],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,4),(⟨2,11,false⟩,5)],.pivot 2 [(⟨2,5,true⟩,4),(⟨2,10,true⟩,5)],.pivot 3 [(⟨2,3,true⟩,3),(⟨3,10,false⟩,6),(⟨3,11,true⟩,7)],.palette #[2,1,2,14,12,14,6,14,6,14,6,14,12,14,14,14],.pivot 2 [(⟨2,5,true⟩,9),(⟨2,11,false⟩,5)],.pivot 2 [(⟨2,5,true⟩,9),(⟨2,10,true⟩,5)],.pivot 3 [(⟨2,3,true⟩,3),(⟨3,10,false⟩,10),(⟨3,11,true⟩,11)],.pivot 12 [(⟨12,13,false⟩,8),(⟨12,13,true⟩,12)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[4,1,4,5,4,5,6,6,14,6,6,6,12,6,14,6],.palette #[2,1,2,6,12,6,6,6,14,6,6,6,12,6,14,6],.pivot 2 [(⟨2,5,true⟩,16),(⟨2,11,false⟩,5)],.pivot 2 [(⟨2,5,true⟩,16),(⟨2,10,true⟩,5)],.pivot 3 [(⟨2,3,true⟩,3),(⟨3,10,false⟩,17),(⟨3,11,true⟩,18)],.palette #[4,1,4,5,4,5,6,6,6,6,14,6,12,6,14,6],.palette #[2,1,2,6,12,6,6,6,6,6,14,6,12,6,14,6],.pivot 2 [(⟨2,5,true⟩,21),(⟨2,11,false⟩,5)],.pivot 2 [(⟨2,5,true⟩,21),(⟨2,10,true⟩,5)],.pivot 3 [(⟨2,3,true⟩,3),(⟨3,10,false⟩,22),(⟨3,11,true⟩,23)],.palette #[12,1,12,3,12,6,6,6,14,6,14,6,12,6,14,6],.pivot 1 [(⟨0,1,true⟩,25),(⟨1,3,false⟩,3)],.palette #[4,4,4,3,4,5,6,6,12,6,14,6,12,6,14,6],.palette #[4,4,4,3,4,5,6,6,14,6,12,6,12,6,14,6],.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩]
private def groups : List PartitionJobs := [(c44,[((.cut 0),0)]),(c45,[((.cut 1),1),(.anchor,13),(.half,14)]),(c47,[((.cut 1),15),(.anchor,19),(.half,14)]),(c48,[((.cut 1),20),(.anchor,24),(.half,14)]),(c49,[((.cut 0),26)]),(c51,[((.cut 1),27),(.anchor,14),(.half,5)]),(c53,[((.cut 1),28),(.anchor,14),(.half,5)]),(c54,[((.cut 0),29)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGT44To54
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGT44To54.rejects
