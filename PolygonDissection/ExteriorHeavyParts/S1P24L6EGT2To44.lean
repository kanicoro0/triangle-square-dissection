import PolygonDissection.ExteriorHeavyParts.S1P24L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT2To44
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c2 : List Block := [⟨258,2,387⟩,⟨656,1,5016⟩,⟨26669,1,44155⟩]
def c3 : List Block := [⟨258,2,387⟩,⟨704,1,5088⟩,⟨26669,1,44155⟩]
def c4 : List Block := [⟨258,2,387⟩,⟨17040,1,29592⟩,⟨43053,1,27771⟩]
def c5 : List Block := [⟨258,2,387⟩,⟨17088,1,29664⟩,⟨43053,1,27771⟩]
def c6 : List Block := [⟨272,2,408⟩,⟨642,1,4995⟩,⟨26669,1,44155⟩]
def c7 : List Block := [⟨272,2,408⟩,⟨644,1,4998⟩,⟨26667,1,44158⟩]
def c8 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨2089,1,3197⟩]
def c9 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨18473,1,27773⟩]
def c10 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨26667,1,44158⟩]
def c11 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨26669,1,44155⟩]
def c12 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨59435,1,3198⟩]
def c13 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨59437,1,3195⟩]
def c15 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨17088,1,29664⟩]
def c16 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨25222,1,45957⟩]
def c17 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨57990,1,4997⟩]
def c18 : List Block := [⟨272,2,408⟩,⟨5184,1,7776⟩,⟨18473,1,27773⟩]
def c19 : List Block := [⟨272,2,408⟩,⟨5184,1,7776⟩,⟨59435,1,3198⟩]
def c20 : List Block := [⟨272,2,408⟩,⟨5184,1,7776⟩,⟨59437,1,3195⟩]
def c21 : List Block := [⟨272,2,408⟩,⟨8898,1,54243⟩,⟨18473,1,27773⟩]
def c22 : List Block := [⟨272,2,408⟩,⟨8900,1,54246⟩,⟨18473,1,27773⟩]
def c25 : List Block := [⟨272,2,408⟩,⟨17026,1,29571⟩,⟨43053,1,27771⟩]
def c26 : List Block := [⟨272,2,408⟩,⟨17028,1,29574⟩,⟨43051,1,27774⟩]
def c27 : List Block := [⟨272,2,408⟩,⟨17088,1,29664⟩,⟨43051,1,27774⟩]
def c28 : List Block := [⟨272,2,408⟩,⟨17088,1,29664⟩,⟨43053,1,27771⟩]
def c29 : List Block := [⟨642,1,4995⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
def c30 : List Block := [⟨642,1,4995⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
def c31 : List Block := [⟨642,1,4995⟩,⟨16384,2,24576⟩,⟨43053,1,27771⟩]
def c32 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨8256,2,49248⟩]
def c33 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨16384,2,24576⟩]
def c34 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨16704,2,25056⟩]
def c35 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18473,1,27773⟩]
def c36 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
def c37 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨18473,1,27773⟩]
def c38 : List Block := [⟨656,1,5016⟩,⟨8514,2,49635⟩,⟨18473,1,27773⟩]
def c39 : List Block := [⟨656,1,5016⟩,⟨8516,2,49638⟩,⟨18473,1,27773⟩]
def c40 : List Block := [⟨656,1,5016⟩,⟨10345,1,52253⟩,⟨16642,2,24963⟩]
def c41 : List Block := [⟨656,1,5016⟩,⟨10345,1,52253⟩,⟨16644,2,24966⟩]
def c42 : List Block := [⟨656,1,5016⟩,⟨16384,2,24576⟩,⟨43051,1,27774⟩]
def c43 : List Block := [⟨656,1,5016⟩,⟨16384,2,24576⟩,⟨43053,1,27771⟩]
def c44 : List Block := [⟨656,1,5016⟩,⟨16384,2,24576⟩,⟨43311,1,28152⟩]
def covers := [c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c15,c16,c17,c18,c19,c20,c21,c22,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.palette #[13,1,13,13,14,13,12,9,8,9,12,13,12,13,14,13],.palette #[13,1,13,13,12,13,14,9,8,9,12,13,12,13,14,13],.palette #[14,1,14,14,4,14,15,9,8,9,15,14,15,14,14,15],.palette #[13,13,2,13,4,13,15,9,8,9,15,13,15,13,13,15],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨5,10,true⟩,6),(⟨6,10,false⟩,6)],.palette #[11,13,13,11,4,11,12,9,8,9,12,11,12,13,13,13],.dual ⟨#[1,0,-1,0,-1,1,-1,-1],0⟩,.palette #[14,13,15,14,4,14,13,9,8,9,15,14,15,13,14,15],.pivot 1 [(⟨1,9,false⟩,9),(⟨1,12,true⟩,9),(⟨1,15,true⟩,10)],.pivot 10 [(⟨2,10,false⟩,11),(⟨10,13,true⟩,11)],.pivot 6 [(⟨6,14,false⟩,12)],.palette #[14,15,13,5,4,5,13,13,8,13,15,14,15,13,14,15],.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.palette #[14,15,13,14,4,14,13,9,8,9,15,14,15,13,14,15],.pivot 1 [(⟨1,9,true⟩,15),(⟨1,12,false⟩,15),(⟨1,15,false⟩,16)],.pivot 10 [(⟨0,10,true⟩,17),(⟨10,13,true⟩,17)],.pivot 5 [(⟨2,5,true⟩,14),(⟨5,14,true⟩,18)],.palette #[13,14,13,13,4,13,12,9,8,9,12,13,12,13,14,13],.palette #[13,13,14,13,4,13,12,9,8,9,12,13,12,13,14,13],.palette #[13,13,12,13,4,13,14,9,8,9,12,13,12,13,14,13],.palette #[13,12,13,13,4,13,14,9,8,9,12,13,12,13,14,13],.pivot 10 [(⟨3,10,true⟩,0),(⟨4,10,false⟩,0)],.palette #[13,1,13,13,12,13,12,9,12,9,12,13,12,13,14,13],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩]
private def rows : List (Job × Nat) := [((c2,(.cut 0)),0),((c3,(.cut 0)),1),((c4,(.cut 0)),2),((c5,(.cut 0)),3),((c6,(.cut 0)),4),((c7,(.cut 0)),5),((c8,(.cut 0)),1),((c9,(.cut 0)),1),((c10,(.cut 0)),1),((c11,(.cut 0)),1),((c12,(.cut 0)),1),((c13,(.cut 0)),1),((c15,(.cut 0)),1),((c16,(.cut 0)),7),((c17,(.cut 0)),8),((c18,(.cut 0)),6),((c19,(.cut 0)),6),((c20,(.cut 0)),6),((c21,(.cut 0)),13),((c22,(.cut 0)),19),((c25,(.cut 0)),20),((c26,(.cut 0)),21),((c27,(.cut 0)),22),((c28,(.cut 0)),23),((c29,(.cut 0)),7),((c30,(.cut 0)),24),((c31,(.cut 0)),25),((c32,(.cut 0)),0),((c33,(.cut 0)),0),((c34,(.cut 0)),0),((c35,(.cut 0)),0),((c36,(.cut 0)),26),((c37,(.cut 0)),0),((c38,(.cut 0)),0),((c39,(.cut 0)),0),((c40,(.cut 0)),0),((c41,(.cut 0)),0),((c42,(.cut 0)),0),((c43,(.cut 0)),0),((c44,(.cut 0)),26)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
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
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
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
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT2To44
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT2To44.rejects
