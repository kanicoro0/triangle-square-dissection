import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT1To41
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1 : List Block := [⟨258,2,24963⟩,⟨656,1,5016⟩,⟨26729,1,52253⟩]
def c2 : List Block := [⟨258,2,24963⟩,⟨656,1,5016⟩,⟨51241,1,44157⟩]
def c3 : List Block := [⟨258,2,24963⟩,⟨704,1,5088⟩,⟨26681,1,52325⟩]
def c4 : List Block := [⟨258,2,24963⟩,⟨704,1,5088⟩,⟨51241,1,44157⟩]
def c5 : List Block := [⟨258,2,24963⟩,⟨1156,1,5766⟩,⟨51241,1,44157⟩]
def c6 : List Block := [⟨258,2,24963⟩,⟨5136,1,7704⟩,⟨24617,1,49277⟩]
def c7 : List Block := [⟨258,2,24963⟩,⟨5136,1,7704⟩,⟨26729,1,52253⟩]
def c8 : List Block := [⟨258,2,24963⟩,⟨5184,1,7776⟩,⟨24617,1,49277⟩]
def c9 : List Block := [⟨258,2,24963⟩,⟨5184,1,7776⟩,⟨26681,1,52325⟩]
def c10 : List Block := [⟨258,2,24963⟩,⟨7248,1,4728⟩,⟨24617,1,49277⟩]
def c11 : List Block := [⟨258,2,24963⟩,⟨8852,1,54174⟩,⟨51241,1,44157⟩]
def c12 : List Block := [⟨258,2,24963⟩,⟨8900,1,54246⟩,⟨51241,1,44157⟩]
def c13 : List Block := [⟨258,2,24963⟩,⟨9424,1,55032⟩,⟨51241,1,44157⟩]
def c14 : List Block := [⟨258,2,24963⟩,⟨24617,1,49277⟩,⟨37892,1,48646⟩]
def c15 : List Block := [⟨258,2,24963⟩,⟨24617,1,49277⟩,⟨39956,1,45598⟩]
def c16 : List Block := [⟨258,2,24963⟩,⟨24617,1,49277⟩,⟨40004,1,45670⟩]
def c17 : List Block := [⟨258,2,24963⟩,⟨26681,1,52325⟩,⟨33984,1,46816⟩]
def c18 : List Block := [⟨258,2,24963⟩,⟨26729,1,52253⟩,⟨33936,1,46744⟩]
def c19 : List Block := [⟨272,2,24984⟩,⟨704,1,5088⟩,⟨18473,1,3197⟩]
def c20 : List Block := [⟨272,2,24984⟩,⟨5184,1,7776⟩,⟨18473,1,3197⟩]
def c21 : List Block := [⟨272,2,24984⟩,⟨9410,1,55011⟩,⟨18473,1,3197⟩]
def c22 : List Block := [⟨272,2,24984⟩,⟨9412,1,55014⟩,⟨18473,1,3197⟩]
def c23 : List Block := [⟨642,1,4995⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
def c24 : List Block := [⟨642,1,4995⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
def c25 : List Block := [⟨656,1,5016⟩,⟨2112,2,3168⟩,⟨24617,1,49277⟩]
def c26 : List Block := [⟨656,1,5016⟩,⟨2370,2,28131⟩,⟨24617,1,49277⟩]
def c27 : List Block := [⟨656,1,5016⟩,⟨2372,2,28134⟩,⟨24617,1,49277⟩]
def c28 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨51241,1,44157⟩]
def c29 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
def c30 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨51241,1,44157⟩]
def c31 : List Block := [⟨656,1,5016⟩,⟨8256,2,49248⟩,⟨18473,1,3197⟩]
def c32 : List Block := [⟨656,1,5016⟩,⟨8454,2,41349⟩,⟨51241,1,44157⟩]
def c33 : List Block := [⟨656,1,5016⟩,⟨16681,1,25085⟩,⟨43014,2,27653⟩]
def c34 : List Block := [⟨656,1,5016⟩,⟨18473,1,3197⟩,⟨32768,2,40960⟩]
def c35 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨34818,2,44035⟩]
def c36 : List Block := [⟨656,1,5016⟩,⟨24617,1,49277⟩,⟨35078,2,52613⟩]
def c37 : List Block := [⟨656,1,5016⟩,⟨26927,1,44536⟩,⟨32768,2,40960⟩]
def c39 : List Block := [⟨914,1,29211⟩,⟨8196,2,49158⟩,⟨51241,1,44157⟩]
def c40 : List Block := [⟨916,1,29214⟩,⟨2112,2,3168⟩,⟨24617,1,49277⟩]
def c41 : List Block := [⟨916,1,29214⟩,⟨8194,2,49155⟩,⟨51241,1,44157⟩]
def covers := [c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37,c39,c40,c41]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0],8⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.pivot 3 [(⟨3,5,false⟩,4),(⟨3,11,false⟩,5),(⟨3,15,false⟩,4)],.palette #[0,1,2,3,4,0,4,2,1,4,2,3,4,4,5,0],.palette #[0,1,2,0,3,0,3,2,1,4,2,0,4,4,5,0],.pivot 11 [(⟨3,11,false⟩,7),(⟨4,11,true⟩,5),(⟨5,11,false⟩,4),(⟨6,11,true⟩,4),(⟨11,15,false⟩,8)],.pivot 4 [(⟨4,6,false⟩,6),(⟨4,11,true⟩,5),(⟨4,15,true⟩,9)],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.palette #[13,8,15,13,6,13,6,15,8,15,12,12,12,13,14,15],.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.palette #[0,1,2,3,4,0,4,4,1,2,4,3,2,4,5,0],.palette #[0,1,2,0,3,0,3,4,1,2,4,0,2,4,5,0],.pivot 10 [(⟨3,10,true⟩,16),(⟨4,10,false⟩,5),(⟨5,10,true⟩,4),(⟨6,10,false⟩,4),(⟨10,15,true⟩,17)],.palette #[13,8,15,13,6,13,6,11,8,11,12,11,12,13,14,15],.dual ⟨#[1,-1,0,0,-1,0,1,-1],1⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],1⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.pivot 10 [(⟨5,10,true⟩,12),(⟨6,10,false⟩,12)],.pivot 10 [(⟨3,10,true⟩,11),(⟨4,10,false⟩,11)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.palette #[11,9,13,15,9,11,12,9,9,9,12,11,12,13,14,15],.pivot 3 [(⟨0,3,false⟩,25),(⟨3,13,true⟩,28)],.pivot 3 [(⟨3,13,true⟩,25)]]
private def rows : List (Job × Nat) := [((c1,(.cut 0)),0),((c2,(.cut 0)),0),((c3,(.cut 0)),1),((c4,(.cut 0)),1),((c5,(.cut 5)),2),((c5,.anchor),3),((c5,.half),10),((c6,(.cut 0)),0),((c7,(.cut 0)),11),((c8,(.cut 0)),1),((c9,(.cut 0)),12),((c10,(.cut 0)),13),((c11,(.cut 0)),14),((c12,(.cut 0)),15),((c13,(.cut 0)),18),((c14,(.cut 0)),19),((c15,(.cut 0)),20),((c16,(.cut 0)),21),((c17,(.cut 0)),22),((c18,(.cut 0)),23),((c19,(.cut 0)),1),((c20,(.cut 0)),12),((c21,(.cut 5)),5),((c21,.anchor),12),((c21,.half),0),((c22,(.cut 5)),5),((c22,.anchor),24),((c22,.half),0),((c23,(.cut 0)),25),((c24,(.cut 0)),26),((c25,(.cut 0)),0),((c26,(.cut 0)),0),((c27,(.cut 0)),0),((c28,(.cut 0)),0),((c29,(.cut 0)),27),((c30,(.cut 0)),0),((c31,(.cut 0)),0),((c32,(.cut 0)),0),((c33,(.cut 0)),27),((c34,(.cut 0)),0),((c35,(.cut 0)),0),((c36,(.cut 0)),0),((c37,(.cut 0)),27),((c39,(.cut 0)),29),((c40,(.cut 5)),20),((c40,.anchor),2),((c40,.half),1),((c41,(.cut 0)),30)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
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
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT1To41
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT1To41.rejects
