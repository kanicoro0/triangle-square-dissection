import PolygonDissection.ExteriorHeavyParts.S1P15L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GT2To35
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c2 : List Block := [⟨264,2,204⟩,⟨642,1,29123⟩,⟨5205,1,53055⟩]
def c3 : List Block := [⟨264,2,204⟩,⟨672,1,4592⟩,⟨20501,1,44095⟩]
def c4 : List Block := [⟨264,2,204⟩,⟨1730,1,45763⟩,⟨20501,1,44095⟩]
def c5 : List Block := [⟨264,2,204⟩,⟨5143,1,28476⟩,⟨17056,1,45552⟩]
def c6 : List Block := [⟨264,2,204⟩,⟨5143,1,28476⟩,⟨26656,1,48688⟩]
def c8 : List Block := [⟨320,2,49344⟩,⟨648,1,4556⟩,⟨4117,1,3135⟩]
def c9 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨18058,1,53967⟩]
def c10 : List Block := [⟨320,2,49344⟩,⟨5149,1,3891⟩,⟨18592,1,46704⟩]
def c11 : List Block := [⟨320,2,49344⟩,⟨5149,1,3891⟩,⟨25120,1,47536⟩]
def c12 : List Block := [⟨642,1,29123⟩,⟨1088,2,49920⟩,⟨4117,1,3135⟩]
def c13 : List Block := [⟨642,1,29123⟩,⟨1088,2,49920⟩,⟨4381,1,3315⟩]
def c14 : List Block := [⟨648,1,4556⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c15 : List Block := [⟨906,1,28943⟩,⟨1088,2,49920⟩,⟨4117,1,3135⟩]
def c16 : List Block := [⟨936,1,4412⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c17 : List Block := [⟨1032,2,780⟩,⟨2562,1,26499⟩,⟨8672,1,51376⟩]
def c18 : List Block := [⟨1032,2,780⟩,⟨2592,1,1968⟩,⟨24706,1,51267⟩]
def c19 : List Block := [⟨1032,2,780⟩,⟨2624,1,51072⟩,⟨24706,1,51267⟩]
def c21 : List Block := [⟨1032,2,780⟩,⟨4405,1,3279⟩,⟨24768,1,26688⟩]
def c22 : List Block := [⟨1032,2,780⟩,⟨8610,1,26803⟩,⟨20501,1,44095⟩]
def c23 : List Block := [⟨1088,2,49920⟩,⟨2178,1,30275⟩,⟨4381,1,3315⟩]
def c24 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩,⟨17032,1,45516⟩]
def c25 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩,⟨17320,1,45372⟩]
def c26 : List Block := [⟨1088,2,49920⟩,⟨4381,1,3315⟩,⟨8706,1,31107⟩]
def c27 : List Block := [⟨1088,2,49920⟩,⟨4381,1,3315⟩,⟨10242,1,32259⟩]
def c28 : List Block := [⟨1088,2,49920⟩,⟨4381,1,3315⟩,⟨24706,1,51267⟩]
def c29 : List Block := [⟨1730,1,45763⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c30 : List Block := [⟨1730,1,45763⟩,⟨4381,1,3315⟩,⟨16384,2,40960⟩]
def c31 : List Block := [⟨1994,1,45583⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
def c32 : List Block := [⟨2184,1,5708⟩,⟨5173,1,3855⟩,⟨16384,2,40960⟩]
def c33 : List Block := [⟨2498,1,46723⟩,⟨5149,1,3891⟩,⟨16384,2,40960⟩]
def c34 : List Block := [⟨3266,1,46403⟩,⟨4381,1,3315⟩,⟨16384,2,40960⟩]
def c35 : List Block := [⟨4381,1,3315⟩,⟨9410,1,43843⟩,⟨16384,2,40960⟩]
def covers := [c2,c3,c4,c5,c6,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 14 [(⟨8,14,false⟩,0),(⟨12,14,true⟩,0)],.pivot 0 [(⟨0,8,true⟩,1)],.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,3),(⟨5,10,false⟩,3)],.pivot 1 [(⟨1,3,false⟩,7)],.palette #[12,13,12,12,12,11,6,14,6,13,12,11,12,13,14],.dual ⟨#[-1,0,-1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,1,-1,0,-1,1,1,-1],0⟩,.pivot 10 [(⟨4,10,true⟩,11),(⟨5,10,false⟩,11)],.pivot 1 [(⟨1,3,false⟩,12)],.palette #[12,6,12,5,12,5,6,9,9,9,6,6,12,6,14],.dual ⟨#[-1,1,-1,0,0,1,0,-1],0⟩,.dual ⟨#[-1,0,-1,1,0,1,1,-1],0⟩,.palette #[12,14,12,3,12,12,6,14,12,11,10,11,12,14,14],.palette #[4,5,4,3,4,5,6,5,5,6,10,6,14,5,14],.palette #[12,13,12,3,12,13,6,13,13,11,10,11,12,13,14],.palette #[14,5,14,3,14,5,6,13,13,11,10,11,12,13,14],.dual ⟨#[0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[12,13,12,5,12,5,6,14,14,14,6,13,12,13,14],.dual ⟨#[-1,0,0,0,0,1,0,0],0⟩,.dual ⟨#[-1,0,-1,1,0,1,0,0],0⟩,.palette #[12,6,12,12,12,13,6,7,7,13,12,6,12,13,14],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩]
private def rows : List (Job × Nat) := [((c2,(.cut 0)),2),((c3,(.cut 0)),3),((c4,(.cut 0)),0),((c5,(.cut 1)),3),((c5,(.cut 3)),0),((c5,(.cut 5)),4),((c5,.anchor),5),((c5,.half),6),((c6,(.cut 1)),3),((c6,(.cut 3)),0),((c6,(.cut 5)),4),((c6,.anchor),5),((c6,.half),6),((c8,(.cut 0)),6),((c9,(.cut 0)),8),((c10,(.cut 0)),9),((c11,(.cut 1)),3),((c11,(.cut 3)),0),((c11,(.cut 5)),3),((c11,.anchor),6),((c11,.half),10),((c12,(.cut 0)),5),((c13,(.cut 0)),7),((c14,(.cut 0)),6),((c15,(.cut 0)),13),((c16,(.cut 0)),14),((c17,(.cut 0)),15),((c18,(.cut 0)),16),((c19,(.cut 0)),17),((c21,(.cut 0)),0),((c22,(.cut 1)),18),((c22,(.cut 3)),19),((c22,(.cut 5)),20),((c22,.anchor),21),((c22,.half),6),((c23,(.cut 1)),5),((c23,(.cut 3)),0),((c23,(.cut 5)),5),((c23,.anchor),6),((c23,.half),22),((c24,(.cut 0)),6),((c25,(.cut 0)),23),((c26,(.cut 1)),5),((c26,(.cut 3)),0),((c26,(.cut 5)),5),((c26,.anchor),6),((c26,.half),22),((c27,(.cut 0)),24),((c28,(.cut 1)),5),((c28,(.cut 3)),0),((c28,(.cut 5)),5),((c28,.anchor),6),((c28,.half),25),((c29,(.cut 0)),5),((c30,(.cut 0)),0),((c31,(.cut 0)),0),((c32,(.cut 0)),0),((c33,(.cut 1)),5),((c33,(.cut 3)),26),((c33,(.cut 5)),5),((c33,.anchor),6),((c33,.half),10),((c34,(.cut 1)),5),((c34,(.cut 3)),27),((c34,(.cut 5)),5),((c34,.anchor),6),((c34,.half),22),((c35,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GT2To35
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GT2To35.rejects
