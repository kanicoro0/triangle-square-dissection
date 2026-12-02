import PolygonDissection.ExteriorHeavyParts.S2P1L26Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGT9To42
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c9 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨51221,1,185919⟩]
def c10 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨57365,1,217151⟩]
def c11 : List Block := [⟨258,2,110787⟩,⟨1216,1,27456⟩,⟨51221,1,185919⟩]
def c13 : List Block := [⟨258,2,110787⟩,⟨8904,1,223692⟩,⟨51221,1,185919⟩]
def c14 : List Block := [⟨258,2,110787⟩,⟨9384,1,199548⟩,⟨51221,1,185919⟩]
def c15 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨51221,1,185919⟩]
def c16 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨57365,1,217151⟩]
def c17 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨51221,1,185919⟩]
def c19 : List Block := [⟨320,2,123072⟩,⟨8842,1,211407⟩,⟨51221,1,185919⟩]
def c20 : List Block := [⟨320,2,123072⟩,⟨9384,1,199548⟩,⟨51221,1,185919⟩]
def c21 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c22 : List Block := [⟨642,1,14787⟩,⟨16661,1,98559⟩,⟨43080,2,112140⟩]
def c23 : List Block := [⟨642,1,14787⟩,⟨18453,1,165439⟩,⟨41288,2,176332⟩]
def c24 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
def c25 : List Block := [⟨648,1,2508⟩,⟨2370,2,218819⟩,⟨24597,1,196671⟩]
def c26 : List Block := [⟨648,1,2508⟩,⟨2370,2,218819⟩,⟨57365,1,217151⟩]
def c27 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨51221,1,185919⟩]
def c28 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
def c29 : List Block := [⟨648,1,2508⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
def c30 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨51221,1,185919⟩]
def c31 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨51479,1,222972⟩]
def c32 : List Block := [⟨648,1,2508⟩,⟨8514,2,184515⟩,⟨18453,1,165439⟩]
def c33 : List Block := [⟨648,1,2508⟩,⟨8514,2,184515⟩,⟨51221,1,185919⟩]
def c34 : List Block := [⟨648,1,2508⟩,⟨16661,1,98559⟩,⟨32768,2,20480⟩]
def c35 : List Block := [⟨648,1,2508⟩,⟨16661,1,98559⟩,⟨43074,2,99843⟩]
def c36 : List Block := [⟨648,1,2508⟩,⟨18453,1,165439⟩,⟨32768,2,20480⟩]
def c37 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
def c38 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨35106,2,222963⟩]
def c39 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨35138,2,198339⟩]
def c40 : List Block := [⟨648,1,2508⟩,⟨26967,1,22268⟩,⟨32768,2,20480⟩]
def c41 : List Block := [⟨906,1,112911⟩,⟨8256,2,221184⟩,⟨51221,1,185919⟩]
def c42 : List Block := [⟨968,1,125196⟩,⟨8194,2,208899⟩,⟨51221,1,185919⟩]
def covers := [c9,c10,c11,c13,c14,c15,c16,c17,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 10 [(⟨2,10,false⟩,4),(⟨3,10,true⟩,4),(⟨4,10,false⟩,5),(⟨5,10,true⟩,5)],.pivot 0 [(⟨0,12,true⟩,6),(⟨0,15,true⟩,6)],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,8),(⟨5,9,false⟩,8)],.pivot 2 [(⟨2,14,false⟩,9),(⟨2,17,false⟩,9)],.pivot 9 [(⟨2,9,true⟩,4),(⟨3,9,false⟩,4),(⟨4,9,true⟩,5),(⟨5,9,false⟩,5)],.pivot 0 [(⟨0,12,true⟩,11),(⟨0,15,true⟩,11)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 0 [(⟨0,9,true⟩,13)],.dual ⟨#[1,-1,0,0,-1,0,1,-1,-1],8192⟩,.pivot 0 [(⟨0,2,false⟩,15),(⟨0,17,false⟩,9)],.pivot 1 [(⟨1,3,false⟩,16),(⟨1,17,true⟩,9)],.pivot 0 [(⟨0,10,false⟩,11),(⟨0,12,true⟩,11)],.pivot 1 [(⟨1,7,true⟩,13)],.pivot 1 [(⟨1,6,false⟩,13)],.pivot 0 [(⟨0,6,true⟩,19),(⟨0,7,false⟩,20)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,0,1,-1,0,1,-1,0],0⟩,.pivot 0 [(⟨0,2,false⟩,9),(⟨0,15,true⟩,9)],.pivot 1 [(⟨1,3,false⟩,24),(⟨1,15,false⟩,9)],.pivot 2 [(⟨2,14,false⟩,9),(⟨2,15,true⟩,9)]]
private def rows : List (Job × Nat) := [((c9,(.cut 0)),0),((c10,(.cut 0)),0),((c11,(.cut 1)),1),((c11,(.cut 13)),2),((c11,(.cut 3)),2),((c11,.anchor),3),((c11,.half),7),((c13,(.cut 0)),10),((c14,(.cut 1)),2),((c14,(.cut 13)),2),((c14,(.cut 3)),1),((c14,.anchor),3),((c14,.half),12),((c15,(.cut 0)),0),((c16,(.cut 0)),0),((c17,(.cut 0)),14),((c19,(.cut 0)),17),((c20,(.cut 1)),2),((c20,(.cut 13)),2),((c20,(.cut 3)),13),((c20,.anchor),3),((c20,.half),18),((c21,(.cut 0)),21),((c22,(.cut 0)),13),((c23,(.cut 0)),22),((c24,(.cut 0)),22),((c25,(.cut 0)),0),((c26,(.cut 0)),0),((c27,(.cut 0)),0),((c28,(.cut 0)),0),((c29,(.cut 0)),0),((c30,(.cut 0)),0),((c31,(.cut 0)),0),((c32,(.cut 0)),23),((c33,(.cut 0)),0),((c34,(.cut 0)),23),((c35,(.cut 0)),0),((c36,(.cut 0)),23),((c37,(.cut 0)),23),((c38,(.cut 0)),0),((c39,(.cut 0)),0),((c40,(.cut 0)),23),((c41,(.cut 0)),25),((c42,(.cut 0)),26)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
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
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGT9To42
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGT9To42.rejects
