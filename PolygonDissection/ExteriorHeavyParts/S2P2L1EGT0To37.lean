import PolygonDissection.ExteriorHeavyParts.S2P2L1Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGT0To37
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨8200,2,217100⟩,⟨17088,1,190912⟩]
def c6 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨2069,1,1599⟩]
def c7 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨10269,1,218675⟩]
def c8 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨10325,1,222783⟩]
def c9 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨8872,1,219644⟩]
def c10 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨8928,1,223728⟩]
def c11 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨17032,1,186828⟩]
def c13 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨25288,1,113100⟩]
def c14 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨10269,1,218675⟩]
def c15 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨10325,1,222783⟩]
def c16 : List Block := [⟨258,2,110787⟩,⟨10269,1,218675⟩,⟨17568,1,166768⟩]
def c17 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨17568,1,166768⟩]
def c18 : List Block := [⟨288,2,98544⟩,⟨642,1,14787⟩,⟨2069,1,1599⟩]
def c19 : List Block := [⟨288,2,98544⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
def c20 : List Block := [⟨288,2,98544⟩,⟨2069,1,1599⟩,⟨25226,1,125391⟩]
def c21 : List Block := [⟨288,2,98544⟩,⟨2069,1,1599⟩,⟨25282,1,121283⟩]
def c22 : List Block := [⟨320,2,123072⟩,⟨672,1,2544⟩,⟨2069,1,1599⟩]
def c23 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨10269,1,218675⟩]
def c24 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨8866,1,211443⟩]
def c25 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨17026,1,178627⟩]
def c26 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨25226,1,125391⟩]
def c27 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩,⟨17032,1,186828⟩]
def c28 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩,⟨21512,1,188172⟩]
def c29 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩]
def c30 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨16384,2,163840⟩]
def c31 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨24904,2,12492⟩]
def c32 : List Block := [⟨642,1,14787⟩,⟨8520,2,176332⟩,⟨18453,1,165439⟩]
def c33 : List Block := [⟨642,1,14787⟩,⟨10589,1,177907⟩,⟨16384,2,163840⟩]
def c34 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
def c35 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
def c36 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8514,2,184515⟩]
def c37 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨16384,2,163840⟩]
def covers := [c0,c6,c7,c8,c9,c10,c11,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,0),(⟨5,9,false⟩,0)],.dual ⟨#[0,0,0,0,0,0,0,0,0],515⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16576⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[4,13,4,13,4,5,6,13,8,13,6,11,6,13,13],.pivot 0 [(⟨0,9,true⟩,7)],.dual ⟨#[-1,-1,1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨2,9,true⟩,14),(⟨3,9,false⟩,14)],.pivot 0 [(⟨0,4,false⟩,15)],.pivot 1 [(⟨1,3,false⟩,1)],.pivot 2 [(⟨2,17,true⟩,7)],.pivot 1 [(⟨1,7,true⟩,7)],.pivot 1 [(⟨1,6,false⟩,7)],.pivot 0 [(⟨0,6,true⟩,19),(⟨0,7,false⟩,20)]]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),1),((c6,(.cut 0)),0),((c7,(.cut 0)),0),((c8,(.cut 0)),0),((c9,(.cut 0)),2),((c10,(.cut 0)),3),((c11,(.cut 0)),4),((c13,(.cut 0)),4),((c14,(.cut 0)),0),((c15,(.cut 0)),0),((c16,(.cut 1)),0),((c16,(.cut 13)),5),((c16,(.cut 3)),0),((c16,.anchor),4),((c16,.half),6),((c17,(.cut 1)),0),((c17,(.cut 13)),7),((c17,(.cut 3)),0),((c17,.anchor),8),((c17,.half),9),((c18,(.cut 0)),10),((c19,(.cut 0)),11),((c20,(.cut 0)),12),((c21,(.cut 0)),10),((c22,(.cut 0)),0),((c23,(.cut 0)),13),((c24,(.cut 0)),16),((c25,(.cut 0)),10),((c26,(.cut 0)),17),((c27,(.cut 0)),18),((c28,(.cut 1)),4),((c28,(.cut 13)),11),((c28,(.cut 3)),11),((c28,.anchor),10),((c28,.half),0),((c29,(.cut 0)),10),((c30,(.cut 0)),10),((c31,(.cut 0)),10),((c32,(.cut 0)),10),((c33,(.cut 0)),21),((c34,(.cut 0)),3),((c35,(.cut 0)),3),((c36,(.cut 0)),0),((c37,(.cut 0)),3)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGT0To37
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGT0To37.rejects
