import PolygonDissection.ExteriorHeavyParts.S2P0L18Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGT5To51
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c5 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
def c6 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨108885,1,198399⟩]
def c7 : List Block := [⟨642,1,2499⟩,⟨18773,1,210687⟩,⟨106504,2,208908⟩]
def c8 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨32768,2,118784⟩]
def c9 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨65800,2,176332⟩]
def c10 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨98568,2,221388⟩]
def c11 : List Block := [⟨642,1,2499⟩,⟨32768,2,118784⟩,⟨92509,1,120563⟩]
def c12 : List Block := [⟨642,1,2499⟩,⟨51541,1,190207⟩,⟨73736,2,188428⟩]
def c13 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
def c14 : List Block := [⟨906,1,14607⟩,⟨59477,1,177727⟩,⟨65536,2,163840⟩]
def c17 : List Block := [⟨1154,1,2883⟩,⟨18773,1,210687⟩,⟨106504,2,208908⟩]
def c21 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨65536,2,163840⟩]
def c22 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66184,1,166348⟩]
def c23 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66696,1,166732⟩]
def c24 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨70664,1,167692⟩]
def c25 : List Block := [⟨18773,1,210687⟩,⟨32768,2,118784⟩,⟨73730,2,188419⟩]
def c26 : List Block := [⟨18773,1,210687⟩,⟨33410,1,121283⟩,⟨73736,2,188428⟩]
def c27 : List Block := [⟨18773,1,210687⟩,⟨33922,1,121667⟩,⟨73736,2,188428⟩]
def c28 : List Block := [⟨18773,1,210687⟩,⟨37890,1,122627⟩,⟨73736,2,188428⟩]
def c29 : List Block := [⟨26709,1,222783⟩,⟨32768,2,118784⟩,⟨66442,1,178447⟩]
def c30 : List Block := [⟨26709,1,222783⟩,⟨33410,1,121283⟩,⟨65800,2,176332⟩]
def c31 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩]
def c32 : List Block := [⟨642,1,2499⟩,⟨125013,1,13887⟩]
def c34 : List Block := [⟨906,1,14607⟩,⟨125013,1,13887⟩]
def c35 : List Block := [⟨5122,1,3843⟩,⟨57685,1,164095⟩]
def c36 : List Block := [⟨5122,1,3843⟩,⟨90453,1,119039⟩]
def c37 : List Block := [⟨5122,1,3843⟩,⟨123221,1,255⟩]
def c38 : List Block := [⟨7178,1,2319⟩,⟨57685,1,164095⟩]
def c39 : List Block := [⟨7178,1,2319⟩,⟨90453,1,119039⟩]
def c40 : List Block := [⟨7178,1,2319⟩,⟨123221,1,255⟩]
def c44 : List Block := [⟨18773,1,210687⟩,⟨32768,2,118784⟩]
def c51 : List Block := [⟨37890,1,122627⟩,⟨90453,1,119039⟩]
def covers := [c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c17,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c34,c35,c36,c37,c38,c39,c40,c44,c51]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,2),(⟨5,9,false⟩,2)],.dual ⟨#[-1,0,0,1,-1,0,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[14,13,14,16,14,5,6,10,14,12,10,14,12,13,14,14,16],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨2,15,false⟩,10),(⟨3,15,true⟩,11),(⟨6,15,true⟩,12),(⟨9,15,true⟩,12)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,14),(⟨5,6,false⟩,14)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16384⟩,.palette #[14,3,14,3,14,16,6,16,14,16,12,12,12,14,14,14,16],.palette #[14,3,14,3,14,15,6,15,14,15,12,12,12,14,14,15,14],.palette #[14,3,14,3,14,9,6,9,14,9,12,12,12,14,14,14,14],.palette #[14,15,14,11,14,11,6,11,14,11,12,11,12,14,14,15,14]]
private def rows : List (Job × Nat) := [((c5,(.cut 0)),0),((c6,(.cut 0)),0),((c7,(.cut 0)),0),((c8,(.cut 0)),0),((c9,(.cut 0)),1),((c10,(.cut 0)),1),((c11,(.cut 0)),0),((c12,(.cut 0)),0),((c13,(.cut 0)),0),((c14,(.cut 0)),3),((c17,(.cut 1)),4),((c17,(.cut 13)),1),((c17,(.cut 3)),5),((c17,.anchor),6),((c17,.half),7),((c21,(.cut 0)),5),((c22,(.cut 0)),3),((c23,(.cut 1)),8),((c23,(.cut 13)),9),((c23,(.cut 3)),5),((c23,.anchor),6),((c23,.half),13),((c24,(.cut 0)),15),((c25,(.cut 0)),5),((c26,(.cut 0)),16),((c27,(.cut 0)),16),((c28,(.cut 0)),16),((c29,(.cut 0)),3),((c30,(.cut 0)),4),((c31,(.cut 0)),0),((c32,(.cut 0)),0),((c34,(.cut 0)),3),((c35,(.cut 0)),1),((c36,(.cut 0)),1),((c37,(.cut 0)),1),((c38,(.cut 0)),17),((c39,(.cut 0)),18),((c40,(.cut 0)),19),((c44,(.cut 0)),5),((c51,(.cut 0)),20)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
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
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGT5To51
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGT5To51.rejects
