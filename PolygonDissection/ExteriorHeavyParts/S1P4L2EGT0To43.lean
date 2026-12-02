import PolygonDissection.ExteriorHeavyParts.S1P4L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGT0To43
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,24771⟩,⟨1216,1,54080⟩,⟨20501,1,3135⟩,⟨33288,2,41356⟩]
def c4 : List Block := [⟨258,2,24771⟩,⟨1216,1,54080⟩,⟨20501,1,3135⟩]
def c5 : List Block := [⟨258,2,24771⟩,⟨9224,1,6924⟩,⟨53813,1,44431⟩]
def c6 : List Block := [⟨258,2,24771⟩,⟨10248,1,7692⟩,⟨49685,1,41407⟩]
def c7 : List Block := [⟨258,2,24771⟩,⟨10248,1,7692⟩,⟨53813,1,44431⟩]
def c8 : List Block := [⟨258,2,24771⟩,⟨14376,1,4668⟩,⟨49685,1,41407⟩]
def c9 : List Block := [⟨258,2,24771⟩,⟨21077,1,52671⟩,⟨33928,1,45900⟩]
def c10 : List Block := [⟨258,2,24771⟩,⟨21077,1,52671⟩,⟨34952,1,46668⟩]
def c11 : List Block := [⟨264,2,204⟩,⟨1730,1,45763⟩,⟨53269,1,44095⟩]
def c12 : List Block := [⟨264,2,204⟩,⟨2722,1,30707⟩,⟨53269,1,44095⟩]
def c13 : List Block := [⟨264,2,204⟩,⟨9218,1,31491⟩,⟨53269,1,44095⟩]
def c14 : List Block := [⟨264,2,204⟩,⟨20501,1,3135⟩,⟨34466,1,54003⟩]
def c15 : List Block := [⟨320,2,49344⟩,⟨1154,1,29507⟩,⟨53789,1,44467⟩]
def c16 : List Block := [⟨320,2,49344⟩,⟨2178,1,30275⟩,⟨53789,1,44467⟩]
def c17 : List Block := [⟨320,2,49344⟩,⟨10248,1,7692⟩,⟨49685,1,41407⟩]
def c18 : List Block := [⟨320,2,49344⟩,⟨14376,1,4668⟩,⟨49685,1,41407⟩]
def c19 : List Block := [⟨320,2,49344⟩,⟨20501,1,3135⟩,⟨34442,1,53967⟩]
def c20 : List Block := [⟨320,2,49344⟩,⟨21015,1,28092⟩,⟨33928,1,45900⟩]
def c21 : List Block := [⟨320,2,49344⟩,⟨21015,1,28092⟩,⟨34952,1,46668⟩]
def c22 : List Block := [⟨834,2,41283⟩,⟨1160,1,4940⟩,⟨53269,1,44095⟩]
def c23 : List Block := [⟨1154,1,29507⟩,⟨4424,2,52428⟩,⟨49685,1,41407⟩]
def c24 : List Block := [⟨1154,1,29507⟩,⟨20821,1,52479⟩,⟨33288,2,41356⟩]
def c25 : List Block := [⟨1160,1,4940⟩,⟨21335,1,44412⟩,⟨32768,2,40960⟩]
def c27 : List Block := [⟨1216,1,54080⟩,⟨20501,1,3135⟩,⟨33546,2,49487⟩]
def c28 : List Block := [⟨1474,1,45955⟩,⟨16917,1,447⟩,⟨36872,2,44044⟩]
def c29 : List Block := [⟨1474,1,45955⟩,⟨21021,1,3507⟩,⟨32768,2,40960⟩]
def c30 : List Block := [⟨1994,1,45583⟩,⟨20501,1,3135⟩,⟨32768,2,40960⟩]
def c31 : List Block := [⟨2178,1,30275⟩,⟨4160,2,52224⟩,⟨16917,1,447⟩]
def c32 : List Block := [⟨2178,1,30275⟩,⟨4680,2,52620⟩,⟨49429,1,41215⟩]
def c33 : List Block := [⟨2178,1,30275⟩,⟨16917,1,447⟩,⟨36872,2,44044⟩]
def c34 : List Block := [⟨2178,1,30275⟩,⟨21077,1,52671⟩,⟨33032,2,41164⟩]
def c35 : List Block := [⟨2184,1,5708⟩,⟨4386,2,27891⟩,⟨49685,1,41407⟩]
def c36 : List Block := [⟨2184,1,5708⟩,⟨16917,1,447⟩,⟨32768,2,40960⟩]
def c37 : List Block := [⟨2184,1,5708⟩,⟨20759,1,27900⟩,⟨33312,2,41392⟩]
def c38 : List Block := [⟨2184,1,5708⟩,⟨21335,1,44412⟩,⟨32768,2,40960⟩]
def c39 : List Block := [⟨2498,1,46723⟩,⟨21021,1,3507⟩,⟨32768,2,40960⟩]
def c40 : List Block := [⟨2698,1,30671⟩,⟨16661,1,255⟩,⟨36896,2,44080⟩]
def c41 : List Block := [⟨2760,1,55244⟩,⟨4098,2,27651⟩,⟨16661,1,255⟩]
def c42 : List Block := [⟨3394,1,42435⟩,⟨16917,1,447⟩,⟨32768,2,40960⟩]
def c43 : List Block := [⟨4098,2,27651⟩,⟨10248,1,7692⟩,⟨16661,1,255⟩]
def covers := [c0,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,0),(⟨5,10,false⟩,0)],.palette #[4,1,4,5,4,5,6,6,1,15,6,15,12,15,14,15],.palette #[2,1,2,13,12,13,6,6,1,15,6,13,12,13,14,15],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.pivot 2 [(⟨2,5,true⟩,3),(⟨2,11,false⟩,4)],.pivot 2 [(⟨2,5,true⟩,3),(⟨2,10,true⟩,4)],.pivot 3 [(⟨2,3,true⟩,1),(⟨3,10,false⟩,5),(⟨3,11,true⟩,6)],.pivot 8 [(⟨8,15,false⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,1],0⟩,.palette #[15,8,15,5,15,5,6,6,8,15,6,13,13,13,14,15],.pivot 2 [(⟨2,8,false⟩,1),(⟨2,15,true⟩,1)],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32771⟩,.palette #[4,5,4,3,4,5,6,5,8,5,6,5,15,6,14,15],.palette #[15,11,4,3,4,11,6,11,8,11,6,11,15,6,14,15],.pivot 1 [(⟨1,4,true⟩,19)],.pivot 0 [(⟨0,10,true⟩,20)],.dual ⟨#[0,0,0,0,0,0,0,0],2⟩,.pivot 0 [(⟨0,11,false⟩,22)],.palette #[4,15,4,3,4,15,6,15,8,15,15,6,12,6,14,15],.pivot 0 [(⟨0,8,false⟩,22)],.pivot 0 [(⟨0,10,true⟩,22)],.palette #[15,7,15,5,15,5,6,7,6,15,7,13,13,13,14,15],.pivot 1 [(⟨1,3,false⟩,1)],.pivot 2 [(⟨2,8,false⟩,1),(⟨2,13,false⟩,1)],.dual ⟨#[0,-1,-1,1,-1,1,1,1],0⟩,.pivot 0 [(⟨0,6,true⟩,22)],.pivot 2 [(⟨2,6,true⟩,1),(⟨2,8,false⟩,1)],.pivot 1 [(⟨0,1,true⟩,1),(⟨1,3,false⟩,1)],.palette #[9,6,9,3,9,5,6,6,6,9,6,13,12,13,14,15],.dual ⟨#[-1,1,0,1,-1,0,-1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[-1,1,0,1,-1,1,-1,-1],203⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1],236⟩,.dual ⟨#[-1,1,0,1,-1,1,-1,-1],395⟩]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),1),((c4,(.cut 1)),2),((c4,.anchor),8),((c4,.half),9),((c5,(.cut 1)),10),((c5,.anchor),11),((c5,.half),12),((c6,(.cut 0)),10),((c7,(.cut 0)),4),((c8,(.cut 0)),13),((c9,(.cut 0)),14),((c10,(.cut 1)),10),((c10,.anchor),15),((c10,.half),16),((c11,(.cut 0)),17),((c12,(.cut 1)),18),((c12,.anchor),21),((c12,.half),10),((c13,(.cut 0)),23),((c14,(.cut 0)),24),((c15,(.cut 0)),25),((c16,(.cut 0)),26),((c17,(.cut 0)),10),((c18,(.cut 0)),27),((c19,(.cut 0)),28),((c20,(.cut 0)),29),((c21,(.cut 1)),10),((c21,.anchor),9),((c21,.half),30),((c22,(.cut 0)),10),((c23,(.cut 0)),25),((c24,(.cut 0)),31),((c25,(.cut 0)),32),((c27,(.cut 0)),33),((c28,(.cut 0)),34),((c29,(.cut 0)),1),((c30,(.cut 0)),28),((c31,(.cut 0)),9),((c32,(.cut 0)),31),((c33,(.cut 0)),9),((c34,(.cut 0)),26),((c35,(.cut 0)),10),((c36,(.cut 0)),10),((c37,(.cut 1)),10),((c37,.anchor),9),((c37,.half),30),((c38,(.cut 1)),10),((c38,.anchor),35),((c38,.half),36),((c39,(.cut 1)),9),((c39,.anchor),10),((c39,.half),16),((c40,(.cut 1)),37),((c40,.anchor),38),((c40,.half),11),((c41,(.cut 1)),10),((c41,.anchor),39),((c41,.half),11),((c42,(.cut 0)),40),((c43,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGT0To43
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGT0To43.rejects
