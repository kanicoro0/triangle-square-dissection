import PolygonDissection.ExteriorHeavyParts.S1P15L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGT2To43
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c2 : List Block := [⟨258,2,195⟩,⟨648,1,4556⟩,⟨20501,1,27711⟩]
def c4 : List Block := [⟨258,2,195⟩,⟨18120,1,45772⟩,⟨36885,1,44095⟩]
def c5 : List Block := [⟨320,2,49344⟩,⟨642,1,4547⟩,⟨4117,1,3135⟩]
def c6 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨50826,1,53967⟩]
def c7 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩,⟨18568,1,30284⟩]
def c8 : List Block := [⟨642,1,4547⟩,⟨4117,1,3135⟩,⟨16384,2,24576⟩]
def c9 : List Block := [⟨906,1,4367⟩,⟨4117,1,3135⟩,⟨16384,2,24576⟩]
def c11 : List Block := [⟨1026,2,771⟩,⟨8648,1,51340⟩,⟨20501,1,27711⟩]
def c12 : List Block := [⟨1026,2,771⟩,⟨20501,1,27711⟩,⟨41384,1,43196⟩]
def c13 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩,⟨17026,1,29123⟩]
def c14 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩,⟨17290,1,28943⟩]
def c15 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩,⟨17032,1,29132⟩]
def c16 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩,⟨18568,1,30284⟩]
def c17 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩,⟨57480,1,51276⟩]
def c18 : List Block := [⟨2178,1,5699⟩,⟨5149,1,3891⟩,⟨16384,2,24576⟩]
def c19 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩,⟨34498,1,29379⟩]
def c20 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩,⟨34762,1,29199⟩]
def c21 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨34504,1,29388⟩]
def c22 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨36040,1,30028⟩]
def c23 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
def c24 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨42184,1,27468⟩]
def c25 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨42568,1,31372⟩]
def c26 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨44104,1,32012⟩]
def c27 : List Block := [⟨5143,1,3900⟩,⟨16384,2,24576⟩,⟨35272,1,30348⟩]
def c28 : List Block := [⟨258,2,195⟩,⟨4117,1,3135⟩]
def c29 : List Block := [⟨258,2,195⟩,⟨5149,1,3891⟩]
def c32 : List Block := [⟨258,2,195⟩,⟨21533,1,28467⟩]
def c35 : List Block := [⟨1026,2,771⟩,⟨4117,1,3135⟩]
def c36 : List Block := [⟨1026,2,771⟩,⟨4381,1,3315⟩]
def c39 : List Block := [⟨1026,2,771⟩,⟨20765,1,27891⟩]
def c42 : List Block := [⟨1290,2,975⟩,⟨8736,1,6576⟩]
def c43 : List Block := [⟨1290,2,975⟩,⟨8768,1,55680⟩]
def covers := [c2,c4,c5,c6,c7,c8,c9,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c32,c35,c36,c39,c42,c43]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,1),(⟨5,10,false⟩,1)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[12,3,12,3,12,13,6,15,6,15,15,13,12,13,15,15],.palette #[12,12,12,11,12,15,6,14,6,15,12,11,12,15,14,15],.palette #[12,3,12,3,12,6,6,9,9,9,6,6,12,6,14,6],.palette #[14,1,14,6,14,15,6,7,6,15,10,15,14,6,14,15],.palette #[4,1,4,5,4,5,6,15,15,6,10,6,14,15,14,15],.palette #[14,1,14,15,14,15,6,7,15,6,10,6,14,15,14,15],.palette #[12,3,12,3,12,15,6,14,14,14,6,15,12,15,14,15],.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.palette #[12,12,12,11,12,13,6,6,6,13,12,11,12,13,14,6],.palette #[4,1,4,5,4,5,6,6,8,6,6,6,12,6,6,6],.palette #[2,1,2,6,12,6,6,6,8,6,6,6,12,6,6,6],.pivot 2 [(⟨2,5,true⟩,16),(⟨2,11,false⟩,0)],.pivot 2 [(⟨2,5,true⟩,16),(⟨2,10,true⟩,0)],.pivot 3 [(⟨2,3,true⟩,2),(⟨3,10,false⟩,17),(⟨3,11,true⟩,18)],.palette #[4,1,4,4,4,5,6,6,8,6,12,6,12,6,6,6],.palette #[4,1,4,4,4,5,6,6,8,6,14,6,14,6,14,6],.palette #[4,1,4,5,4,5,6,6,6,6,10,6,12,6,6,6],.palette #[2,1,2,6,12,6,6,6,6,6,10,6,12,6,6,6],.pivot 2 [(⟨2,5,true⟩,23),(⟨2,11,false⟩,0)],.pivot 2 [(⟨2,5,true⟩,23),(⟨2,10,true⟩,0)],.pivot 3 [(⟨2,3,true⟩,2),(⟨3,10,false⟩,24),(⟨3,11,true⟩,25)],.palette #[4,1,4,4,4,5,6,6,12,6,10,6,12,6,6,6],.palette #[4,1,4,4,4,5,6,6,14,6,10,6,14,6,14,6],.palette #[6,10,6,10,6,13,6,6,10,9,10,6,6,13,6,6],.palette #[15,10,15,10,15,15,6,15,10,9,10,15,15,6,15,15]]
private def groups : List PartitionJobs := [(c2,[((.cut 0),0)]),(c4,[((.cut 0),2)]),(c5,[((.cut 0),3)]),(c6,[((.cut 0),4)]),(c7,[((.cut 0),5)]),(c8,[((.cut 0),3)]),(c9,[((.cut 0),6)]),(c11,[((.cut 1),0),(.anchor,7),(.half,3)]),(c12,[((.cut 1),8),(.anchor,9),(.half,3)]),(c13,[((.cut 0),3)]),(c14,[((.cut 0),10)]),(c15,[((.cut 0),2)]),(c16,[((.cut 1),0),(.anchor,3),(.half,11)]),(c17,[((.cut 1),0),(.anchor,3),(.half,12)]),(c18,[((.cut 0),13)]),(c19,[((.cut 0),3)]),(c20,[((.cut 0),13)]),(c21,[((.cut 0),13)]),(c22,[((.cut 1),0),(.anchor,3),(.half,11)]),(c23,[((.cut 0),13)]),(c24,[((.cut 0),13)]),(c25,[((.cut 0),13)]),(c26,[((.cut 0),0)]),(c27,[((.cut 0),14)]),(c28,[((.cut 1),15),(.anchor,19),(.half,3)]),(c29,[((.cut 1),20),(.anchor,0),(.half,3)]),(c32,[((.cut 1),21),(.anchor,0),(.half,3)]),(c35,[((.cut 1),22),(.anchor,26),(.half,3)]),(c36,[((.cut 1),27),(.anchor,0),(.half,3)]),(c39,[((.cut 1),28),(.anchor,0),(.half,3)]),(c42,[((.cut 0),29)]),(c43,[((.cut 0),30)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGT2To43
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGT2To43.rejects
