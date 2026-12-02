import PolygonDissection.ExteriorHeavyParts.S1P24L1Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.GT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,24963⟩,⟨656,1,5016⟩,⟨10345,1,52253⟩]
def c1 : List Block := [⟨258,2,24963⟩,⟨656,1,5016⟩,⟨18473,1,44157⟩]
def c2 : List Block := [⟨258,2,24963⟩,⟨656,1,5016⟩,⟨26669,1,27771⟩]
def c3 : List Block := [⟨258,2,24963⟩,⟨704,1,5088⟩,⟨10297,1,52325⟩]
def c4 : List Block := [⟨258,2,24963⟩,⟨704,1,5088⟩,⟨18473,1,44157⟩]
def c5 : List Block := [⟨258,2,24963⟩,⟨1156,1,5766⟩,⟨18473,1,44157⟩]
def c6 : List Block := [⟨258,2,24963⟩,⟨5136,1,7704⟩,⟨10345,1,52253⟩]
def c7 : List Block := [⟨258,2,24963⟩,⟨5136,1,7704⟩,⟨26669,1,27771⟩]
def c8 : List Block := [⟨258,2,24963⟩,⟨5184,1,7776⟩,⟨10297,1,52325⟩]
def c9 : List Block := [⟨258,2,24963⟩,⟨8852,1,54174⟩,⟨18473,1,44157⟩]
def c10 : List Block := [⟨258,2,24963⟩,⟨8900,1,54246⟩,⟨18473,1,44157⟩]
def c11 : List Block := [⟨258,2,24963⟩,⟨9424,1,55032⟩,⟨18473,1,44157⟩]
def c12 : List Block := [⟨258,2,24963⟩,⟨10297,1,52325⟩,⟨17600,1,46816⟩]
def c13 : List Block := [⟨258,2,24963⟩,⟨10345,1,52253⟩,⟨17552,1,46744⟩]
def c14 : List Block := [⟨272,2,24984⟩,⟨704,1,5088⟩,⟨2089,1,3197⟩]
def c15 : List Block := [⟨272,2,24984⟩,⟨704,1,5088⟩,⟨26667,1,27774⟩]
def c16 : List Block := [⟨272,2,24984⟩,⟨704,1,5088⟩,⟨26669,1,27771⟩]
def c17 : List Block := [⟨272,2,24984⟩,⟨2089,1,3197⟩,⟨5184,1,7776⟩]
def c18 : List Block := [⟨272,2,24984⟩,⟨2089,1,3197⟩,⟨9410,1,55011⟩]
def c19 : List Block := [⟨272,2,24984⟩,⟨2089,1,3197⟩,⟨9412,1,55014⟩]
def c20 : List Block := [⟨272,2,24984⟩,⟨5184,1,7776⟩,⟨26667,1,27774⟩]
def c21 : List Block := [⟨272,2,24984⟩,⟨5184,1,7776⟩,⟨26669,1,27771⟩]
def c22 : List Block := [⟨642,1,4995⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
def c23 : List Block := [⟨642,1,4995⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
def c24 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨8256,2,49248⟩]
def c25 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨16384,2,40960⟩]
def c26 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c27 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c28 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨18473,1,44157⟩]
def c29 : List Block := [⟨656,1,5016⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
def c30 : List Block := [⟨914,1,29211⟩,⟨8196,2,49158⟩,⟨18473,1,44157⟩]
def c31 : List Block := [⟨916,1,29214⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 3 [(⟨3,5,false⟩,5),(⟨3,11,false⟩,5),(⟨3,15,false⟩,6)],.palette #[0,1,2,3,4,0,4,2,1,4,2,3,4,4,0],.palette #[0,1,2,0,3,0,3,2,1,4,2,0,4,4,0],.pivot 11 [(⟨3,11,false⟩,8),(⟨4,11,true⟩,5),(⟨5,11,false⟩,6),(⟨6,11,true⟩,6),(⟨11,15,false⟩,9)],.pivot 4 [(⟨4,6,false⟩,7),(⟨4,11,true⟩,5),(⟨4,15,true⟩,10)],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.palette #[0,1,2,3,4,0,4,4,1,2,4,3,2,4,0],.palette #[0,1,2,0,3,0,3,4,1,2,4,0,2,4,0],.pivot 10 [(⟨3,10,true⟩,15),(⟨4,10,false⟩,5),(⟨5,10,true⟩,6),(⟨6,10,false⟩,6),(⟨10,15,true⟩,16)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],37⟩,.dual ⟨#[0,0,0,0,0,0,0,0],25⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.pivot 10 [(⟨5,10,true⟩,12),(⟨6,10,false⟩,12)],.pivot 10 [(⟨3,10,true⟩,0),(⟨4,10,false⟩,0)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.palette #[11,9,13,14,9,11,12,9,9,9,12,11,12,13,14],.pivot 3 [(⟨0,3,false⟩,23),(⟨3,13,true⟩,26)],.pivot 3 [(⟨3,13,true⟩,23)]]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),0),((c2,(.cut 0)),0),((c3,(.cut 0)),1),((c4,(.cut 0)),1),((c5,(.cut 1)),2),((c5,(.cut 3)),2),((c5,(.cut 5)),3),((c5,.anchor),4),((c5,.half),11),((c6,(.cut 0)),0),((c7,(.cut 0)),0),((c8,(.cut 0)),12),((c9,(.cut 0)),13),((c10,(.cut 0)),14),((c11,(.cut 0)),17),((c12,(.cut 0)),18),((c13,(.cut 0)),19),((c14,(.cut 0)),1),((c15,(.cut 0)),1),((c16,(.cut 0)),1),((c17,(.cut 0)),12),((c18,(.cut 1)),20),((c18,(.cut 3)),2),((c18,(.cut 5)),2),((c18,.anchor),12),((c18,.half),0),((c19,(.cut 1)),21),((c19,(.cut 3)),2),((c19,(.cut 5)),2),((c19,.anchor),22),((c19,.half),0),((c20,(.cut 0)),12),((c21,(.cut 0)),12),((c22,(.cut 0)),23),((c23,(.cut 0)),24),((c24,(.cut 0)),0),((c25,(.cut 0)),0),((c26,(.cut 0)),0),((c27,(.cut 0)),25),((c28,(.cut 0)),0),((c29,(.cut 0)),25),((c30,(.cut 0)),27),((c31,(.cut 0)),28)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.GT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.GT0To31.rejects
