import PolygonDissection.ExteriorHeavyParts.S1P9L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.ZEGT34To45
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c34 : List Block := [⟨4631,1,3516⟩,⟨16384,2,24576⟩,⟨34248,1,29580⟩]
def c35 : List Block := [⟨4631,1,3516⟩,⟨16384,2,24576⟩,⟨35272,1,30348⟩]
def c36 : List Block := [⟨4693,1,52671⟩,⟨16642,2,24771⟩,⟨33928,1,45900⟩]
def c37 : List Block := [⟨4693,1,52671⟩,⟨16642,2,24771⟩,⟨34952,1,46668⟩]
def c38 : List Block := [⟨9218,1,6915⟩,⟨16648,2,24780⟩,⟨37429,1,44431⟩]
def c39 : List Block := [⟨10242,1,7683⟩,⟨16384,2,24576⟩,⟨33621,1,24959⟩]
def c40 : List Block := [⟨10242,1,7683⟩,⟨16648,2,24780⟩,⟨33301,1,41407⟩]
def c41 : List Block := [⟨10242,1,7683⟩,⟨16648,2,24780⟩,⟨37429,1,44431⟩]
def c42 : List Block := [⟨10242,1,7683⟩,⟨16917,1,25023⟩,⟨37160,2,44284⟩]
def c43 : List Block := [⟨10242,1,7683⟩,⟨17237,1,41343⟩,⟨36872,2,44044⟩]
def c44 : List Block := [⟨14346,1,4623⟩,⟨16384,2,24576⟩,⟨33621,1,24959⟩]
def c45 : List Block := [⟨14346,1,4623⟩,⟨16672,2,24816⟩,⟨33301,1,41407⟩]
def covers := [c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.pivot 10 [(⟨4,10,true⟩,0),(⟨5,10,false⟩,0)],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.pivot 2 [(⟨2,8,false⟩,1),(⟨2,15,true⟩,1)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,1],0⟩,.palette #[12,13,12,3,12,12,6,6,14,15,6,13,12,13,14,15],.pivot 2 [(⟨2,3,true⟩,8),(⟨2,7,true⟩,7),(⟨2,13,true⟩,7)],.pivot 0 [(⟨0,10,true⟩,9),(⟨0,11,false⟩,9)],.palette #[6,3,6,3,6,10,6,10,6,6,10,13,13,13,14,6],.palette #[15,3,15,3,15,14,6,6,14,15,6,13,13,13,14,15]]
private def groups : List PartitionJobs := [(c34,[((.cut 0),1)]),(c35,[((.cut 1),2),(.anchor,3),(.half,0)]),(c36,[((.cut 0),4)]),(c37,[((.cut 1),2),(.anchor,5),(.half,0)]),(c38,[((.cut 1),3),(.anchor,6),(.half,7)]),(c39,[((.cut 0),3)]),(c40,[((.cut 0),3)]),(c41,[((.cut 0),10)]),(c42,[((.cut 0),3)]),(c43,[((.cut 0),3)]),(c44,[((.cut 0),11)]),(c45,[((.cut 0),12)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.ZEGT34To45
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.ZEGT34To45.rejects
