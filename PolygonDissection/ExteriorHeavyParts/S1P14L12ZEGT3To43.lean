import PolygonDissection.ExteriorHeavyParts.S1P14L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGT3To43
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c3 : List Block := [⟨258,2,195⟩,⟨648,1,4556⟩,⟨53269,1,27711⟩]
def c4 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨20501,1,3135⟩]
def c5 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨50197,1,25407⟩]
def c7 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨50197,1,25407⟩]
def c8 : List Block := [⟨258,2,195⟩,⟨14408,1,53772⟩,⟨50197,1,25407⟩]
def c10 : List Block := [⟨258,2,195⟩,⟨34504,1,45772⟩,⟨86037,1,44095⟩]
def c11 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨33794,2,25347⟩]
def c12 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨34058,2,25551⟩]
def c13 : List Block := [⟨1026,2,771⟩,⟨8648,1,51340⟩,⟨53269,1,27711⟩]
def c15 : List Block := [⟨1026,2,771⟩,⟨41384,1,26812⟩,⟨86037,1,44095⟩]
def c16 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩,⟨33416,1,29132⟩]
def c17 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩,⟨34952,1,30284⟩]
def c18 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩,⟨106632,1,51276⟩]
def c19 : List Block := [⟨1290,2,975⟩,⟨8768,1,55680⟩,⟨53269,1,27711⟩]
def c20 : List Block := [⟨1290,2,975⟩,⟨41504,1,31152⟩,⟨86037,1,44095⟩]
def c21 : List Block := [⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨50197,1,25407⟩]
def c22 : List Block := [⟨4362,2,3279⟩,⟨17429,1,831⟩,⟨41152,1,43072⟩]
def c23 : List Block := [⟨4362,2,3279⟩,⟨17429,1,831⟩,⟨106688,1,2112⟩]
def c24 : List Block := [⟨4362,2,3279⟩,⟨33440,1,29168⟩,⟨82965,1,41791⟩]
def c25 : List Block := [⟨4362,2,3279⟩,⟨34976,1,30320⟩,⟨82965,1,41791⟩]
def c26 : List Block := [⟨17429,1,831⟩,⟨32768,2,24576⟩,⟨73920,1,26688⟩]
def c27 : List Block := [⟨17429,1,831⟩,⟨37130,2,27855⟩,⟨73920,1,26688⟩]
def c28 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨67272,1,29388⟩]
def c29 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨68808,1,30028⟩]
def c30 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨73920,1,26688⟩]
def c31 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨74952,1,27468⟩]
def c35 : List Block := [⟨258,2,195⟩,⟨54301,1,28467⟩]
def c36 : List Block := [⟨642,1,4547⟩,⟨20501,1,3135⟩]
def c38 : List Block := [⟨906,1,4367⟩,⟨20501,1,3135⟩]
def c39 : List Block := [⟨962,1,53507⟩,⟨20501,1,3135⟩]
def c40 : List Block := [⟨1026,2,771⟩,⟨20765,1,3315⟩]
def c43 : List Block := [⟨1026,2,771⟩,⟨53533,1,27891⟩]
def covers := [c3,c4,c5,c7,c8,c10,c11,c12,c13,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c35,c36,c38,c39,c40,c43]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 14 [(⟨8,14,false⟩,1),(⟨12,14,true⟩,1)],.dual ⟨#[0,0,1,0,-1,0,-1,-1],0⟩,.pivot 4 [(⟨4,5,true⟩,1),(⟨4,9,false⟩,3),(⟨4,13,false⟩,3)],.palette #[2,1,2,16,15,16,6,6,8,6,15,16,12,16,14,15,16],.dual ⟨#[0,1,0,0,-1,0,-1,-1],0⟩,.pivot 2 [(⟨2,5,true⟩,5),(⟨2,13,false⟩,6)],.pivot 2 [(⟨2,5,true⟩,5),(⟨2,9,false⟩,6)],.pivot 3 [(⟨2,3,true⟩,4),(⟨3,9,true⟩,7),(⟨3,13,true⟩,8)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[4,1,4,5,4,5,6,16,8,16,15,6,16,6,14,15,16],.dual ⟨#[0,0,0,0,1,0,-1,-1],512⟩,.pivot 4 [(⟨4,5,true⟩,12),(⟨4,8,true⟩,3),(⟨4,13,false⟩,3)],.palette #[2,1,2,16,15,16,6,16,8,16,15,6,12,6,14,15,16],.pivot 2 [(⟨2,5,true⟩,14),(⟨2,13,false⟩,6)],.pivot 2 [(⟨2,5,true⟩,14),(⟨2,8,true⟩,6)],.pivot 3 [(⟨2,3,true⟩,13),(⟨3,8,false⟩,15),(⟨3,13,true⟩,16)],.pivot 12 [(⟨12,15,true⟩,17)],.dual ⟨#[0,-1,1,0,1,-1,-1,-1],0⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,20),(⟨5,10,false⟩,20)],.palette #[4,1,4,5,4,5,6,6,16,6,15,16,12,16,14,15,16],.palette #[15,1,15,6,15,16,6,7,6,16,10,16,15,6,14,15,16],.palette #[4,1,4,5,4,5,6,15,15,6,10,6,16,15,14,15,16],.palette #[16,1,16,15,16,15,6,7,15,6,10,6,16,15,14,15,16],.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,0,1,0,0],0⟩,.palette #[15,3,15,3,15,16,6,16,10,9,10,16,15,6,14,15,16],.palette #[16,3,16,3,16,15,6,6,10,9,10,6,16,15,14,15,16],.palette #[10,1,10,3,10,11,6,6,12,11,10,11,12,6,14,6,6],.dual ⟨#[-1,1,-1,-1,1,1,0,0],0⟩,.pivot 8 [(⟨4,8,true⟩,31),(⟨5,8,false⟩,31)],.pivot 1 [(⟨0,1,true⟩,30),(⟨1,3,false⟩,32)],.palette #[16,3,16,3,16,15,6,15,8,15,16,6,12,6,14,15,16],.pivot 4 [(⟨4,9,false⟩,3),(⟨4,13,true⟩,3)],.palette #[10,1,10,3,10,11,6,6,15,11,10,11,15,6,14,15,6],.dual ⟨#[-1,1,-1,0,1,0,0,0],0⟩,.pivot 8 [(⟨4,8,true⟩,37),(⟨5,8,false⟩,37)],.pivot 1 [(⟨0,1,true⟩,36),(⟨1,3,false⟩,38)],.palette #[4,1,4,4,4,5,6,6,8,6,15,6,15,6,14,15,6],.palette #[12,3,12,3,12,6,6,9,9,9,6,6,12,6,14,6,6],.palette #[4,1,4,4,4,5,6,6,12,6,10,6,12,6,14,6,6],.palette #[4,1,4,4,4,5,6,6,15,6,10,6,15,6,14,15,6]]
private def groups : List PartitionJobs := [(c3,[((.cut 0),0)]),(c4,[((.cut 0),2)]),(c5,[((.cut 1),1),(.anchor,9),(.half,10)]),(c7,[((.cut 1),11),(.anchor,18),(.half,10)]),(c8,[((.cut 1),0),(.anchor,19),(.half,10)]),(c10,[((.cut 0),21)]),(c11,[((.cut 1),22),(.anchor,1),(.half,10)]),(c12,[((.cut 0),1)]),(c13,[((.cut 1),0),(.anchor,23),(.half,10)]),(c15,[((.cut 1),24),(.anchor,25),(.half,10)]),(c16,[((.cut 0),0)]),(c17,[((.cut 1),0),(.anchor,10),(.half,26)]),(c18,[((.cut 1),0),(.anchor,10),(.half,27)]),(c19,[((.cut 0),28)]),(c20,[((.cut 0),29)]),(c21,[((.cut 0),12)]),(c22,[((.cut 0),12)]),(c23,[((.cut 0),33)]),(c24,[((.cut 0),34)]),(c25,[((.cut 0),35)]),(c26,[((.cut 0),12)]),(c27,[((.cut 0),39)]),(c28,[((.cut 0),0)]),(c29,[((.cut 0),12)]),(c30,[((.cut 0),12)]),(c31,[((.cut 0),12)]),(c35,[((.cut 1),40),(.anchor,0),(.half,10)]),(c36,[((.cut 0),10)]),(c38,[((.cut 0),41)]),(c39,[((.cut 0),10)]),(c40,[((.cut 1),42),(.anchor,0),(.half,10)]),(c43,[((.cut 1),43),(.anchor,0),(.half,10)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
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
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGT3To43
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.ZEGT3To43.rejects
