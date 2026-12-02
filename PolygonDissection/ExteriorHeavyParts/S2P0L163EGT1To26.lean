import PolygonDissection.ExteriorHeavyParts.S2P0L163Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.EGT1To26
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1 : List Block := [⟨642,1,2499⟩,⟨16392,2,24588⟩,⟨43349,1,26367⟩]
def c2 : List Block := [⟨642,1,2499⟩,⟨18773,1,63231⟩,⟨40968,2,61452⟩]
def c4 : List Block := [⟨1154,1,2883⟩,⟨18773,1,63231⟩,⟨40968,2,61452⟩]
def c5 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨32768,2,49152⟩]
def c6 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨33416,1,51660⟩]
def c7 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨33928,1,52044⟩]
def c8 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨37896,1,53004⟩]
def c9 : List Block := [⟨642,1,2499⟩,⟨59477,1,38463⟩]
def c10 : List Block := [⟨906,1,39183⟩,⟨59477,1,38463⟩]
def c11 : List Block := [⟨5122,1,3843⟩,⟨24917,1,49407⟩]
def c12 : List Block := [⟨5122,1,3843⟩,⟨57685,1,255⟩]
def c13 : List Block := [⟨7178,1,2319⟩,⟨24917,1,49407⟩]
def c14 : List Block := [⟨7178,1,2319⟩,⟨57685,1,255⟩]
def c17 : List Block := [⟨18773,1,63231⟩,⟨32768,2,49152⟩]
def c19 : List Block := [⟨24917,1,49407⟩,⟨37890,1,52995⟩]
def c20 : List Block := [⟨24917,1,49407⟩,⟨39946,1,51471⟩]
def c21 : List Block := [⟨26967,1,50940⟩,⟨32768,2,49152⟩]
def c26 : List Block := [⟨51541,1,14079⟩]
def covers := [c1,c2,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c17,c19,c20,c21,c26]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,1],4096⟩,.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 9 [(⟨4,9,true⟩,4),(⟨5,9,false⟩,4)],.pivot 6 [(⟨3,6,false⟩,5),(⟨6,14,true⟩,5)],.pivot 6 [(⟨2,6,true⟩,5),(⟨6,14,true⟩,5)],.pivot 15 [(⟨2,15,true⟩,6),(⟨3,15,false⟩,7)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.palette #[14,13,14,15,14,5,6,10,14,12,10,14,12,13,14,15],.dual ⟨#[-1,1,0,0,-1,0,1,1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,1],0⟩,.pivot 15 [(⟨2,15,true⟩,11),(⟨3,15,false⟩,12),(⟨9,15,false⟩,13)],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 6 [(⟨4,6,true⟩,15),(⟨5,6,false⟩,15)],.dual ⟨#[-1,0,0,0,-1,1,1,0],0⟩,.palette #[14,3,14,3,14,15,6,15,14,15,12,12,12,14,14,15],.palette #[15,3,15,3,15,9,6,9,15,9,12,12,12,15,15,15],.palette #[14,15,14,11,14,11,6,11,14,11,12,11,12,14,14,15],.palette #[14,15,14,15,14,9,6,9,14,9,12,12,12,14,14,15]]
private def rows : List (Job × Nat) := [((c1,(.cut 0)),0),((c2,(.cut 0)),0),((c4,(.cut 1)),0),((c4,(.cut 3)),1),((c4,(.cut 5)),0),((c4,.anchor),2),((c4,.half),3),((c5,(.cut 0)),1),((c6,(.cut 0)),8),((c7,(.cut 1)),9),((c7,(.cut 3)),1),((c7,(.cut 5)),10),((c7,.anchor),2),((c7,.half),14),((c8,(.cut 0)),16),((c9,(.cut 0)),0),((c10,(.cut 0)),5),((c11,(.cut 0)),17),((c12,(.cut 0)),17),((c13,(.cut 0)),18),((c14,(.cut 0)),19),((c17,(.cut 0)),1),((c19,(.cut 0)),20),((c20,(.cut 0)),21),((c21,(.cut 0)),1),((c26,(.cut 0)),1)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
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
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.EGT1To26
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.EGT1To26.rejects
