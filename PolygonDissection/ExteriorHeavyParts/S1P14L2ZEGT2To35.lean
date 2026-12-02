import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT2To35
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c2 : List Block := [⟨264,2,204⟩,⟨642,1,29123⟩,⟨21589,1,53055⟩]
def c3 : List Block := [⟨264,2,204⟩,⟨642,1,29123⟩,⟨50197,1,41791⟩]
def c4 : List Block := [⟨264,2,204⟩,⟨672,1,4592⟩,⟨53269,1,44095⟩]
def c5 : List Block := [⟨264,2,204⟩,⟨704,1,53696⟩,⟨20501,1,3135⟩]
def c6 : List Block := [⟨264,2,204⟩,⟨1730,1,45763⟩,⟨53269,1,44095⟩]
def c7 : List Block := [⟨264,2,204⟩,⟨4770,1,32243⟩,⟨50197,1,41791⟩]
def c9 : List Block := [⟨264,2,204⟩,⟨10242,1,32259⟩,⟨50197,1,41791⟩]
def c10 : List Block := [⟨264,2,204⟩,⟨14370,1,29235⟩,⟨50197,1,41791⟩]
def c11 : List Block := [⟨264,2,204⟩,⟨21527,1,28476⟩,⟨33440,1,45552⟩]
def c12 : List Block := [⟨264,2,204⟩,⟨21527,1,28476⟩,⟨43040,1,48688⟩]
def c13 : List Block := [⟨320,2,49344⟩,⟨21533,1,3891⟩,⟨34976,1,46704⟩]
def c14 : List Block := [⟨320,2,49344⟩,⟨21533,1,3891⟩,⟨41504,1,47536⟩]
def c15 : List Block := [⟨642,1,29123⟩,⟨1088,2,49920⟩,⟨20765,1,3315⟩]
def c16 : List Block := [⟨642,1,29123⟩,⟨4392,2,3324⟩,⟨50197,1,41791⟩]
def c17 : List Block := [⟨704,1,53696⟩,⟨1026,2,25347⟩,⟨20501,1,3135⟩]
def c18 : List Block := [⟨704,1,53696⟩,⟨1290,2,25551⟩,⟨20501,1,3135⟩]
def c19 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨33800,2,41740⟩]
def c20 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨34088,2,41980⟩]
def c21 : List Block := [⟨1032,2,780⟩,⟨2562,1,26499⟩,⟨49429,1,41215⟩]
def c22 : List Block := [⟨1032,2,780⟩,⟨2592,1,1968⟩,⟨20759,1,27900⟩]
def c23 : List Block := [⟨1032,2,780⟩,⟨8610,1,26803⟩,⟨53269,1,44095⟩]
def c25 : List Block := [⟨1088,2,49920⟩,⟨2178,1,30275⟩,⟨20765,1,3315⟩]
def c26 : List Block := [⟨1088,2,49920⟩,⟨20765,1,3315⟩,⟨41090,1,51267⟩]
def c27 : List Block := [⟨1320,2,1020⟩,⟨2178,1,30275⟩,⟨53269,1,44095⟩]
def c28 : List Block := [⟨1320,2,1020⟩,⟨8706,1,31107⟩,⟨53269,1,44095⟩]
def c29 : List Block := [⟨1730,1,45763⟩,⟨20765,1,3315⟩,⟨32768,2,40960⟩]
def c30 : List Block := [⟨2178,1,30275⟩,⟨4392,2,3324⟩,⟨50197,1,41791⟩]
def c31 : List Block := [⟨2184,1,5708⟩,⟨21557,1,3855⟩,⟨32768,2,40960⟩]
def c32 : List Block := [⟨2498,1,46723⟩,⟨21533,1,3891⟩,⟨32768,2,40960⟩]
def c33 : List Block := [⟨3266,1,46403⟩,⟨20765,1,3315⟩,⟨32768,2,40960⟩]
def c34 : List Block := [⟨4362,2,27855⟩,⟨17429,1,831⟩,⟨41152,1,26688⟩]
def c35 : List Block := [⟨4392,2,3324⟩,⟨17429,1,831⟩,⟨41152,1,26688⟩]
def covers := [c2,c3,c4,c5,c6,c7,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,1,0,-1,-1],512⟩,.pivot 14 [(⟨9,14,true⟩,0),(⟨12,14,false⟩,0)],.pivot 0 [(⟨0,8,true⟩,1)],.dual ⟨#[0,0,-1,1,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 14 [(⟨8,14,false⟩,4),(⟨12,14,true⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0],8192⟩,.palette #[4,5,4,3,4,5,6,5,8,5,15,6,5,6,14,15],.palette #[15,9,4,3,4,9,6,9,8,9,15,6,9,13,14,15],.pivot 1 [(⟨1,4,true⟩,8)],.pivot 10 [(⟨10,14,false⟩,9)],.pivot 0 [(⟨0,8,true⟩,10)],.dual ⟨#[0,-1,0,1,0,0,0,0],0⟩,.pivot 0 [(⟨0,9,false⟩,6)],.dual ⟨#[-1,0,1,0,1,-1,-1,-1],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0],0⟩,.palette #[12,13,12,12,12,11,6,15,6,13,12,11,12,13,14,15],.dual ⟨#[-1,0,-1,-1,1,1,1,-1],0⟩,.palette #[4,1,4,5,4,5,6,6,15,6,1,15,12,15,14,15],.palette #[4,5,4,3,4,5,6,6,5,6,15,5,12,5,14,15],.palette #[4,5,4,3,4,5,6,5,5,6,10,6,15,5,14,15],.dual ⟨#[0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,0,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,1,0,0,0],0⟩,.pivot 8 [(⟨4,8,true⟩,25),(⟨5,8,false⟩,25)],.dual ⟨#[-1,1,-1,0,1,0,0,0],0⟩,.pivot 8 [(⟨4,8,true⟩,27),(⟨5,8,false⟩,27)],.pivot 1 [(⟨0,1,true⟩,26),(⟨1,3,false⟩,28)]]
private def groups : List PartitionJobs := [(c2,[((.cut 0),2)]),(c3,[((.cut 0),0)]),(c4,[((.cut 0),3)]),(c5,[((.cut 0),5)]),(c6,[((.cut 0),6)]),(c7,[((.cut 1),7),(.anchor,11),(.half,12)]),(c9,[((.cut 0),13)]),(c10,[((.cut 1),4),(.anchor,14),(.half,12)]),(c11,[((.cut 1),3),(.anchor,15),(.half,12)]),(c12,[((.cut 1),3),(.anchor,15),(.half,12)]),(c13,[((.cut 0),16)]),(c14,[((.cut 1),3),(.anchor,12),(.half,17)]),(c15,[((.cut 0),15)]),(c16,[((.cut 0),0)]),(c17,[((.cut 1),18),(.anchor,4),(.half,15)]),(c18,[((.cut 0),4)]),(c19,[((.cut 1),19),(.anchor,4),(.half,12)]),(c20,[((.cut 0),4)]),(c21,[((.cut 0),15)]),(c22,[((.cut 1),3),(.anchor,15),(.half,12)]),(c23,[((.cut 1),20),(.anchor,21),(.half,12)]),(c25,[((.cut 1),15),(.anchor,12),(.half,22)]),(c26,[((.cut 1),15),(.anchor,12),(.half,23)]),(c27,[((.cut 0),24)]),(c28,[((.cut 0),24)]),(c29,[((.cut 0),15)]),(c30,[((.cut 0),4)]),(c31,[((.cut 0),0)]),(c32,[((.cut 1),15),(.anchor,12),(.half,17)]),(c33,[((.cut 0),0)]),(c34,[((.cut 0),29)]),(c35,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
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
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT2To35
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGT2To35.rejects
