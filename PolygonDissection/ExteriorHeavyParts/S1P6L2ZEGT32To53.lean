import PolygonDissection.ExteriorHeavyParts.S1P6L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.ZEGT32To53
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨1994,1,45583⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c33 : List Block := [⟨2178,1,30275⟩,⟨4693,1,52671⟩,⟨16648,2,41164⟩]
def c34 : List Block := [⟨2184,1,5708⟩,⟨4375,1,27900⟩,⟨16928,2,41392⟩]
def c35 : List Block := [⟨2184,1,5708⟩,⟨4951,1,44412⟩,⟨16384,2,40960⟩]
def c36 : List Block := [⟨2498,1,46723⟩,⟨4637,1,3507⟩,⟨16384,2,40960⟩]
def c37 : List Block := [⟨4117,1,3135⟩,⟨10242,1,32259⟩,⟨17224,2,24908⟩]
def c38 : List Block := [⟨4117,1,3135⟩,⟨10506,1,32463⟩,⟨16928,2,41392⟩]
def c39 : List Block := [⟨4375,1,27900⟩,⟨10248,1,7692⟩,⟨16928,2,41392⟩]
def c49 : List Block := [⟨834,2,41283⟩,⟨26632,1,48652⟩]
def c52 : List Block := [⟨4117,1,3135⟩,⟨17162,2,49487⟩]
def c53 : List Block := [⟨4117,1,3135⟩,⟨17218,2,323⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c49,c52,c53]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,0),(⟨5,10,false⟩,0)],.pivot 1 [(⟨1,3,false⟩,1)],.palette #[0,1,2,3,2,1,4,4,1,5,4,1,0,1,5],.dual ⟨#[-1,0,-1,0,0,1,0,0],0⟩,.pivot 1 [(⟨1,4,true⟩,3),(⟨1,10,false⟩,4),(⟨1,11,true⟩,4)],.pivot 0 [(⟨0,10,true⟩,5)],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.pivot 13 [],.palette #[4,3,4,3,4,5,6,6,3,14,6,3,12,3,14],.palette #[0,1,2,1,0,3,4,4,1,5,4,1,2,1,5],.dual ⟨#[-1,-1,0,0,0,1,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,15),(⟨0,10,true⟩,16),(⟨0,11,false⟩,16)],.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.palette #[12,6,12,13,12,12,6,12,6,6,12,13,12,13,14],.pivot 1 [(⟨0,1,true⟩,1),(⟨1,3,false⟩,1)],.palette #[4,6,4,5,4,5,6,13,6,6,13,13,12,13,6],.palette #[2,6,2,13,12,13,6,10,6,6,10,13,12,13,6],.pivot 2 [(⟨2,5,true⟩,22),(⟨2,11,false⟩,7)],.pivot 2 [(⟨2,5,true⟩,22),(⟨2,10,true⟩,7)],.pivot 3 [(⟨2,3,true⟩,1),(⟨3,10,false⟩,23),(⟨3,11,true⟩,24)]]
private def groups : List PartitionJobs := [(c32,[((.cut 0),2)]),(c33,[((.cut 0),6)]),(c34,[((.cut 1),7),(.anchor,8),(.half,9)]),(c35,[((.cut 1),7),(.anchor,10),(.half,11)]),(c36,[((.cut 1),8),(.anchor,7),(.half,12)]),(c37,[((.cut 0),13)]),(c38,[((.cut 1),14),(.anchor,17),(.half,18)]),(c39,[((.cut 0),7)]),(c49,[((.cut 0),19)]),(c52,[((.cut 0),20)]),(c53,[((.cut 1),21),(.anchor,25),(.half,8)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.ZEGT32To53
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.ZEGT32To53.rejects
