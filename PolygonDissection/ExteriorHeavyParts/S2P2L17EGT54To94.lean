import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT54To94
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c54 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨57408,2,110592⟩]
def c55 : List Block := [⟨648,1,2508⟩,⟨2389,1,124671⟩,⟨57346,2,122883⟩]
def c56 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨18453,1,120383⟩]
def c57 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
def c58 : List Block := [⟨648,1,2508⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
def c59 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨18453,1,120383⟩]
def c60 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨51479,1,222972⟩]
def c61 : List Block := [⟨648,1,2508⟩,⟨8482,2,209139⟩,⟨18453,1,120383⟩]
def c62 : List Block := [⟨648,1,2508⟩,⟨8544,2,221424⟩,⟨18453,1,120383⟩]
def c63 : List Block := [⟨648,1,2508⟩,⟨10583,1,186108⟩,⟨49152,2,184320⟩]
def c64 : List Block := [⟨648,1,2508⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
def c65 : List Block := [⟨648,1,2508⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
def c66 : List Block := [⟨648,1,2508⟩,⟨18453,1,120383⟩,⟨41282,2,118979⟩]
def c67 : List Block := [⟨648,1,2508⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
def c68 : List Block := [⟨704,1,27072⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
def c69 : List Block := [⟨704,1,27072⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
def c70 : List Block := [⟨936,1,2364⟩,⟨2069,1,99903⟩,⟨16384,2,20480⟩]
def c71 : List Block := [⟨936,1,2364⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
def c72 : List Block := [⟨936,1,2364⟩,⟨8194,2,208899⟩,⟨18453,1,120383⟩]
def c73 : List Block := [⟨936,1,2364⟩,⟨8256,2,221184⟩,⟨18453,1,120383⟩]
def c74 : List Block := [⟨968,1,26892⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
def c75 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c76 : List Block := [⟨1154,1,15171⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
def c77 : List Block := [⟨1154,1,15171⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
def c87 : List Block := [⟨1160,1,2892⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
def c88 : List Block := [⟨1216,1,27456⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
def c89 : List Block := [⟨1216,1,27456⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
def c90 : List Block := [⟨2069,1,99903⟩,⟨5122,1,16131⟩,⟨57672,2,110796⟩]
def c91 : List Block := [⟨2069,1,99903⟩,⟨9354,1,211791⟩,⟨16672,2,20720⟩]
def c92 : List Block := [⟨2069,1,99903⟩,⟨9384,1,199548⟩,⟨16384,2,20480⟩]
def c93 : List Block := [⟨2069,1,99903⟩,⟨9674,1,220047⟩,⟨16384,2,20480⟩]
def c94 : List Block := [⟨2069,1,99903⟩,⟨9794,1,217731⟩,⟨16384,2,20480⟩]
def covers := [c54,c55,c56,c57,c58,c59,c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c87,c88,c89,c90,c91,c92,c93,c94]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.palette #[14,13,14,5,14,5,15,9,9,9,15,14,15,13,14,15],.palette #[14,15,14,5,14,5,13,9,9,9,15,14,15,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,9,false⟩,9)],.pivot 1 [(⟨1,6,false⟩,9)],.pivot 0 [(⟨0,6,true⟩,10),(⟨0,9,true⟩,11)],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.pivot 12 [(⟨12,13,false⟩,14),(⟨12,14,false⟩,5),(⟨12,16,false⟩,15),(⟨12,16,true⟩,15)],.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.pivot 4 [(⟨4,5,true⟩,16),(⟨4,7,false⟩,17),(⟨4,10,false⟩,17)],.pivot 2 [(⟨2,6,true⟩,18),(⟨2,9,true⟩,18)],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 10 [(⟨2,10,false⟩,22),(⟨3,10,true⟩,22),(⟨4,10,false⟩,23),(⟨5,10,true⟩,23)],.pivot 0 [(⟨0,12,true⟩,24),(⟨0,15,false⟩,24)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩]
private def rows : List (Job × Nat) := [((c54,(.cut 0)),0),((c55,(.cut 0)),0),((c56,(.cut 0)),1),((c57,(.cut 0)),0),((c58,(.cut 0)),0),((c59,(.cut 0)),1),((c60,(.cut 0)),0),((c61,(.cut 0)),2),((c62,(.cut 0)),2),((c63,(.cut 0)),0),((c64,(.cut 0)),2),((c65,(.cut 0)),2),((c66,(.cut 0)),2),((c67,(.cut 0)),0),((c68,(.cut 0)),3),((c69,(.cut 0)),4),((c70,(.cut 0)),5),((c71,(.cut 0)),6),((c72,(.cut 0)),7),((c73,(.cut 0)),8),((c74,(.cut 0)),2),((c75,(.cut 0)),12),((c76,(.cut 0)),13),((c77,(.cut 0)),12),((c87,(.cut 1)),2),((c87,(.cut 13)),2),((c87,(.cut 3)),19),((c87,.anchor),20),((c87,.half),17),((c88,(.cut 0)),3),((c89,(.cut 1)),6),((c89,(.cut 13)),6),((c89,(.cut 3)),21),((c89,.anchor),20),((c89,.half),25),((c90,(.cut 0)),13),((c91,(.cut 0)),6),((c92,(.cut 0)),26),((c93,(.cut 0)),27),((c94,(.cut 0)),28)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t72 : RejectedPartition record.model := ⟨c72,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
def t74 : RejectedPartition record.model := ⟨c74,rejects _ (by decide +kernel)⟩
def t75 : RejectedPartition record.model := ⟨c75,rejects _ (by decide +kernel)⟩
def t76 : RejectedPartition record.model := ⟨c76,rejects _ (by decide +kernel)⟩
def t77 : RejectedPartition record.model := ⟨c77,rejects _ (by decide +kernel)⟩
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t89 : RejectedPartition record.model := ⟨c89,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t91 : RejectedPartition record.model := ⟨c91,rejects _ (by decide +kernel)⟩
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
def t94 : RejectedPartition record.model := ⟨c94,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT54To94
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT54To94.rejects
