import PolygonDissection.ExteriorHeavyParts.S1P14L0Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.GT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨288,2,240⟩,⟨642,1,29123⟩,⟨21533,1,44851⟩]
def c1 : List Block := [⟨288,2,240⟩,⟨642,1,29123⟩,⟨21589,1,53055⟩]
def c2 : List Block := [⟨288,2,240⟩,⟨704,1,53696⟩,⟨20501,1,3135⟩]
def c3 : List Block := [⟨288,2,240⟩,⟨10242,1,32259⟩,⟨21533,1,44851⟩]
def c4 : List Block := [⟨320,2,49344⟩,⟨2178,1,30275⟩,⟨21557,1,3855⟩]
def c5 : List Block := [⟨642,1,29123⟩,⟨1088,2,49920⟩,⟨20789,1,3279⟩]
def c6 : List Block := [⟨704,1,53696⟩,⟨1026,2,25347⟩,⟨20501,1,3135⟩]
def c7 : List Block := [⟨704,1,53696⟩,⟨1314,2,25587⟩,⟨20501,1,3135⟩]
def c8 : List Block := [⟨1088,2,49920⟩,⟨2178,1,30275⟩,⟨20789,1,3279⟩]
def c9 : List Block := [⟨258,2,24771⟩,⟨21557,1,3855⟩]
def c13 : List Block := [⟨642,1,29123⟩,⟨20501,1,3135⟩]
def c14 : List Block := [⟨672,1,4592⟩,⟨20501,1,3135⟩]
def c16 : List Block := [⟨930,1,28979⟩,⟨20501,1,3135⟩]
def c17 : List Block := [⟨992,1,53552⟩,⟨20501,1,3135⟩]
def c18 : List Block := [⟨1026,2,25347⟩,⟨20789,1,3279⟩]
def c22 : List Block := [⟨1674,1,53967⟩,⟨20501,1,3135⟩]
def c23 : List Block := [⟨1730,1,45763⟩,⟨20501,1,3135⟩]
def c24 : List Block := [⟨1962,1,53823⟩,⟨20501,1,3135⟩]
def c25 : List Block := [⟨1994,1,4623⟩,⟨20501,1,3135⟩]
def c26 : List Block := [⟨2018,1,45619⟩,⟨20501,1,3135⟩]
def c27 : List Block := [⟨8610,1,26803⟩,⟨17429,1,831⟩]
def c28 : List Block := [⟨8672,1,51376⟩,⟨17429,1,831⟩]
def c29 : List Block := [⟨12714,1,50367⟩,⟨17429,1,831⟩]
def c31 : List Block := [⟨12770,1,42163⟩,⟨17429,1,831⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c13,c14,c16,c17,c18,c22,c23,c24,c25,c26,c27,c28,c29,c31]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,1,0,-1,-1],512⟩,.pivot 14 [(⟨9,14,true⟩,0),(⟨12,14,false⟩,0)],.pivot 0 [(⟨0,8,true⟩,1)],.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.pivot 14 [(⟨8,14,false⟩,3),(⟨12,14,true⟩,3)],.dual ⟨#[-1,0,0,1,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,-1,0,-1,1,1,1,-1],0⟩,.palette #[4,1,4,5,4,5,6,6,5,6,1,5,12,5,14],.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.palette #[5,1,5,6,5,5,6,6,1,6,12,6,12,6,14],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.pivot 10 [(⟨2,10,true⟩,13),(⟨3,10,false⟩,13)],.pivot 0 [(⟨0,4,false⟩,14)],.pivot 8 [(⟨8,9,true⟩,0),(⟨8,13,true⟩,0),(⟨8,14,false⟩,3)],.pivot 12 [(⟨12,15,false⟩,16),(⟨12,15,true⟩,16)],.dual ⟨#[-1,1,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,18),(⟨5,10,false⟩,18)],.pivot 1 [(⟨1,3,false⟩,19)],.palette #[4,5,4,5,4,5,6,5,5,5,5,6,12,6,14],.dual ⟨#[-1,-1,1,0,1,0,0,0],0⟩,.pivot 8 [(⟨2,8,true⟩,22),(⟨3,8,false⟩,22)],.pivot 0 [(⟨0,4,false⟩,23)]]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),2),((c2,(.cut 0)),4),((c3,(.cut 1)),5),((c3,(.cut 3)),0),((c3,(.cut 5)),5),((c3,.anchor),6),((c3,.half),7),((c4,(.cut 1)),5),((c4,(.cut 3)),0),((c4,(.cut 5)),5),((c4,.anchor),7),((c4,.half),8),((c5,(.cut 0)),5),((c6,(.cut 1)),9),((c6,(.cut 3)),10),((c6,(.cut 5)),10),((c6,.anchor),3),((c6,.half),5),((c7,(.cut 0)),3),((c8,(.cut 1)),5),((c8,(.cut 3)),0),((c8,(.cut 5)),5),((c8,.anchor),7),((c8,.half),11),((c9,(.cut 1)),12),((c9,(.cut 3)),0),((c9,(.cut 5)),0),((c9,.anchor),7),((c9,.half),5),((c13,(.cut 0)),5),((c14,(.cut 0)),7),((c16,(.cut 0)),15),((c17,(.cut 0)),7),((c18,(.cut 0)),17),((c22,(.cut 0)),20),((c23,(.cut 0)),5),((c24,(.cut 0)),21),((c25,(.cut 0)),20),((c26,(.cut 0)),15),((c27,(.cut 0)),24),((c28,(.cut 0)),7),((c29,(.cut 0)),10),((c31,(.cut 0)),24)]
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
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.GT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.GT0To31.rejects
