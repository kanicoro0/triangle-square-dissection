import PolygonDissection.ExteriorHeavyParts.S2P0L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGT6To49
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c6 : List Block := [⟨642,1,2499⟩,⟨8200,2,122892⟩,⟨117077,1,124671⟩]
def c7 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨108885,1,198399⟩]
def c8 : List Block := [⟨642,1,2499⟩,⟨18773,1,210687⟩,⟨106504,2,208908⟩]
def c9 : List Block := [⟨642,1,2499⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
def c10 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨92509,1,22259⟩]
def c11 : List Block := [⟨642,1,2499⟩,⟨49160,2,217100⟩,⟨76117,1,218879⟩]
def c12 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
def c13 : List Block := [⟨906,1,14607⟩,⟨59477,1,177727⟩,⟨65536,2,163840⟩]
def c18 : List Block := [⟨1154,1,2883⟩,⟨32768,2,20480⟩,⟨92509,1,22259⟩]
def c21 : List Block := [⟨8194,2,122883⟩,⟨18773,1,210687⟩,⟨98304,2,184320⟩]
def c22 : List Block := [⟨8194,2,122883⟩,⟨18773,1,210687⟩,⟨98952,1,186828⟩]
def c23 : List Block := [⟨8194,2,122883⟩,⟨18773,1,210687⟩,⟨99464,1,187212⟩]
def c24 : List Block := [⟨8194,2,122883⟩,⟨18773,1,210687⟩,⟨103432,1,188172⟩]
def c25 : List Block := [⟨16386,2,196611⟩,⟨32768,2,20480⟩,⟨76117,1,218879⟩]
def c26 : List Block := [⟨16386,2,196611⟩,⟨33416,1,22988⟩,⟨76117,1,218879⟩]
def c27 : List Block := [⟨16386,2,196611⟩,⟨33928,1,23372⟩,⟨76117,1,218879⟩]
def c28 : List Block := [⟨16386,2,196611⟩,⟨37896,1,24332⟩,⟨76117,1,218879⟩]
def c29 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩]
def c30 : List Block := [⟨642,1,2499⟩,⟨125013,1,13887⟩]
def c32 : List Block := [⟨906,1,14607⟩,⟨125013,1,13887⟩]
def c33 : List Block := [⟨5122,1,3843⟩,⟨24917,1,184575⟩]
def c34 : List Block := [⟨5122,1,3843⟩,⟨57685,1,164095⟩]
def c35 : List Block := [⟨5122,1,3843⟩,⟨90453,1,20735⟩]
def c36 : List Block := [⟨5122,1,3843⟩,⟨123221,1,255⟩]
def c37 : List Block := [⟨7178,1,2319⟩,⟨24917,1,184575⟩]
def c38 : List Block := [⟨7178,1,2319⟩,⟨57685,1,164095⟩]
def c39 : List Block := [⟨7178,1,2319⟩,⟨90453,1,20735⟩]
def c40 : List Block := [⟨7178,1,2319⟩,⟨123221,1,255⟩]
def c45 : List Block := [⟨18773,1,210687⟩,⟨98304,2,184320⟩]
def c47 : List Block := [⟨24917,1,184575⟩,⟨37890,1,24323⟩]
def c48 : List Block := [⟨24917,1,184575⟩,⟨39946,1,22799⟩]
def c49 : List Block := [⟨24917,1,184575⟩,⟨70658,1,167683⟩]
def covers := [c6,c7,c8,c9,c10,c11,c12,c13,c18,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c32,c33,c34,c35,c36,c37,c38,c39,c40,c45,c47,c48,c49]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8204⟩,.pivot 15 [(⟨13,15,true⟩,3),(⟨15,16,false⟩,4),(⟨15,17,false⟩,4)],.pivot 0 [(⟨0,6,true⟩,5),(⟨0,9,true⟩,5)],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.palette #[14,13,14,16,14,5,6,10,14,12,10,14,12,13,14,16,16],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,4,2,0,3,2,0,3,1,0,5,5],.pivot 12 [(⟨2,12,false⟩,11),(⟨3,12,true⟩,12),(⟨9,12,true⟩,13),(⟨12,17,true⟩,14)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,16),(⟨5,6,false⟩,16)],.pivot 6 [(⟨3,6,false⟩,2),(⟨6,14,false⟩,2)],.pivot 6 [(⟨2,6,true⟩,2),(⟨6,14,false⟩,2)],.pivot 12 [(⟨2,12,false⟩,18),(⟨3,12,true⟩,19)],.palette #[16,14,16,15,16,5,6,10,16,12,10,16,12,16,14,15,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[14,3,14,3,14,16,6,16,14,16,12,12,12,14,14,16,16],.palette #[14,3,14,3,14,16,6,16,14,16,12,12,12,14,14,14,16],.palette #[14,3,14,3,14,15,6,15,14,15,12,12,12,14,14,15,14],.palette #[14,3,14,3,14,9,6,9,14,9,12,12,12,14,14,14,14],.palette #[14,15,14,16,14,16,6,16,14,16,12,16,12,14,14,15,16],.palette #[14,15,14,15,14,16,6,16,14,16,12,12,12,14,14,15,16],.palette #[14,16,14,15,14,15,6,15,14,15,12,15,12,14,14,15,16]]
private def rows : List (Job × Nat) := [((c6,(.cut 0)),0),((c7,(.cut 0)),0),((c8,(.cut 0)),0),((c9,(.cut 0)),0),((c10,(.cut 0)),0),((c11,(.cut 0)),0),((c12,(.cut 0)),0),((c13,(.cut 0)),2),((c18,(.cut 1)),0),((c18,(.cut 13)),0),((c18,(.cut 3)),6),((c18,.anchor),7),((c18,.half),8),((c21,(.cut 0)),3),((c22,(.cut 0)),2),((c23,(.cut 1)),9),((c23,(.cut 13)),10),((c23,(.cut 3)),3),((c23,.anchor),7),((c23,.half),15),((c24,(.cut 0)),17),((c25,(.cut 0)),3),((c26,(.cut 0)),20),((c27,(.cut 1)),9),((c27,(.cut 13)),21),((c27,(.cut 3)),22),((c27,.anchor),7),((c27,.half),15),((c28,(.cut 0)),17),((c29,(.cut 0)),0),((c30,(.cut 0)),0),((c32,(.cut 0)),2),((c33,(.cut 0)),23),((c34,(.cut 0)),23),((c35,(.cut 0)),23),((c36,(.cut 0)),23),((c37,(.cut 0)),24),((c38,(.cut 0)),25),((c39,(.cut 0)),26),((c40,(.cut 0)),27),((c45,(.cut 0)),3),((c47,(.cut 0)),28),((c48,(.cut 0)),29),((c49,(.cut 0)),30)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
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
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGT6To49
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGT6To49.rejects
