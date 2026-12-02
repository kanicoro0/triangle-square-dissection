import PolygonDissection.ExteriorHeavyParts.S1P6L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.ZEGT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,24771⟩,⟨1216,1,54080⟩,⟨4117,1,3135⟩]
def c1 : List Block := [⟨258,2,24771⟩,⟨4117,1,3135⟩,⟨16904,2,41356⟩]
def c2 : List Block := [⟨258,2,24771⟩,⟨4117,1,3135⟩,⟨17544,1,45900⟩]
def c3 : List Block := [⟨258,2,24771⟩,⟨4117,1,3135⟩,⟨18120,1,29388⟩]
def c4 : List Block := [⟨258,2,24771⟩,⟨4693,1,52671⟩,⟨17544,1,45900⟩]
def c5 : List Block := [⟨258,2,24771⟩,⟨4693,1,52671⟩,⟨18568,1,46668⟩]
def c6 : List Block := [⟨258,2,24771⟩,⟨9224,1,6924⟩,⟨21045,1,44431⟩]
def c7 : List Block := [⟨258,2,24771⟩,⟨10248,1,7692⟩,⟨21045,1,44431⟩]
def c8 : List Block := [⟨264,2,204⟩,⟨1730,1,45763⟩,⟨4117,1,3135⟩]
def c9 : List Block := [⟨264,2,204⟩,⟨1730,1,45763⟩,⟨20501,1,44095⟩]
def c10 : List Block := [⟨264,2,204⟩,⟨2722,1,30707⟩,⟨20501,1,44095⟩]
def c11 : List Block := [⟨264,2,204⟩,⟨4117,1,3135⟩,⟨10304,1,56832⟩]
def c12 : List Block := [⟨264,2,204⟩,⟨4117,1,3135⟩,⟨18114,1,4803⟩]
def c13 : List Block := [⟨264,2,204⟩,⟨4117,1,3135⟩,⟨18144,1,29424⟩]
def c14 : List Block := [⟨264,2,204⟩,⟨9218,1,31491⟩,⟨20501,1,44095⟩]
def c15 : List Block := [⟨320,2,49344⟩,⟨1154,1,29507⟩,⟨4117,1,3135⟩]
def c16 : List Block := [⟨320,2,49344⟩,⟨1154,1,29507⟩,⟨21021,1,44467⟩]
def c17 : List Block := [⟨320,2,49344⟩,⟨2178,1,30275⟩,⟨21021,1,44467⟩]
def c18 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨17544,1,45900⟩]
def c19 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨18058,1,53967⟩]
def c20 : List Block := [⟨320,2,49344⟩,⟨4631,1,28092⟩,⟨17544,1,45900⟩]
def c21 : List Block := [⟨320,2,49344⟩,⟨4631,1,28092⟩,⟨18568,1,46668⟩]
def c22 : List Block := [⟨834,2,41283⟩,⟨4117,1,3135⟩,⟨10248,1,7692⟩]
def c23 : List Block := [⟨834,2,41283⟩,⟨10248,1,7692⟩,⟨20501,1,44095⟩]
def c24 : List Block := [⟨1154,1,29507⟩,⟨4117,1,3135⟩,⟨16648,2,41164⟩]
def c25 : List Block := [⟨1154,1,29507⟩,⟨4117,1,3135⟩,⟨17224,2,24908⟩]
def c26 : List Block := [⟨1154,1,29507⟩,⟨4437,1,52479⟩,⟨16904,2,41356⟩]
def c27 : List Block := [⟨1160,1,4940⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c28 : List Block := [⟨1160,1,4940⟩,⟨4951,1,44412⟩,⟨16384,2,40960⟩]
def c29 : List Block := [⟨1474,1,45955⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c30 : List Block := [⟨1474,1,45955⟩,⟨4117,1,3135⟩,⟨16904,2,41356⟩]
def c31 : List Block := [⟨1474,1,45955⟩,⟨4637,1,3507⟩,⟨16384,2,40960⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[4,1,4,5,4,5,6,6,1,14,6,14,12,14,14],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,1),(⟨5,10,false⟩,1)],.palette #[2,1,2,13,12,13,6,6,1,14,6,13,12,13,14],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.pivot 2 [(⟨2,5,true⟩,3),(⟨2,11,false⟩,4)],.pivot 2 [(⟨2,5,true⟩,3),(⟨2,10,true⟩,4)],.pivot 3 [(⟨2,3,true⟩,2),(⟨3,10,false⟩,5),(⟨3,11,true⟩,6)],.pivot 8 [(⟨8,15,false⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.pivot 2 [(⟨2,8,false⟩,2),(⟨2,15,true⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32771⟩,.palette #[4,5,4,3,4,5,6,5,8,5,6,5,14,6,14],.palette #[14,11,4,3,4,11,6,11,8,11,6,11,14,6,14],.pivot 1 [(⟨1,4,true⟩,17)],.pivot 0 [(⟨0,10,true⟩,18)],.palette #[4,14,4,3,4,14,6,14,8,14,14,6,12,6,14],.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.palette #[0,1,2,3,2,1,4,4,1,5,4,1,0,1,5],.dual ⟨#[-1,0,-1,0,0,1,0,0],0⟩,.pivot 1 [(⟨1,4,true⟩,22),(⟨1,10,false⟩,23),(⟨1,11,true⟩,23)],.pivot 0 [(⟨0,11,false⟩,24)],.pivot 0 [(⟨0,8,false⟩,24)],.pivot 0 [(⟨0,10,true⟩,24)],.pivot 1 [(⟨1,3,false⟩,2)],.pivot 2 [(⟨2,8,false⟩,2),(⟨2,13,false⟩,2)],.dual ⟨#[0,-1,-1,1,-1,1,1,1],0⟩,.pivot 0 [(⟨0,6,true⟩,24)],.pivot 2 [(⟨2,6,true⟩,2),(⟨2,8,false⟩,2)]]
private def groups : List PartitionJobs := [(c0,[((.cut 1),0),(.anchor,8),(.half,9)]),(c1,[((.cut 0),2)]),(c2,[((.cut 0),10)]),(c3,[((.cut 0),4)]),(c4,[((.cut 0),11)]),(c5,[((.cut 1),4),(.anchor,12),(.half,13)]),(c6,[((.cut 1),4),(.anchor,1),(.half,14)]),(c7,[((.cut 0),4)]),(c8,[((.cut 0),9)]),(c9,[((.cut 0),15)]),(c10,[((.cut 1),16),(.anchor,19),(.half,10)]),(c11,[((.cut 0),20)]),(c12,[((.cut 0),9)]),(c13,[((.cut 0),21)]),(c14,[((.cut 0),25)]),(c15,[((.cut 0),9)]),(c16,[((.cut 0),26)]),(c17,[((.cut 0),27)]),(c18,[((.cut 0),10)]),(c19,[((.cut 0),28)]),(c20,[((.cut 0),29)]),(c21,[((.cut 1),4),(.anchor,9),(.half,30)]),(c22,[((.cut 0),4)]),(c23,[((.cut 0),4)]),(c24,[((.cut 0),9)]),(c25,[((.cut 0),9)]),(c26,[((.cut 0),31)]),(c27,[((.cut 0),10)]),(c28,[((.cut 0),32)]),(c29,[((.cut 0),9)]),(c30,[((.cut 0),9)]),(c31,[((.cut 0),2)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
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
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.ZEGT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.ZEGT0To31.rejects
