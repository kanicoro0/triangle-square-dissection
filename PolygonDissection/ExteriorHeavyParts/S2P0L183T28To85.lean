import PolygonDissection.ExteriorHeavyParts.S2P0L183Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.T28To85
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c28 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,12336⟩,⟨51541,1,63231⟩]
def c42 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨59477,1,50751⟩]
def c44 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨59477,1,50751⟩]
def c46 : List Block := [⟨258,2,195⟩,⟨33416,1,39372⟩,⟨92245,1,38463⟩]
def c48 : List Block := [⟨642,1,2499⟩,⟨8200,2,12300⟩,⟨51541,1,63231⟩]
def c56 : List Block := [⟨642,1,2499⟩,⟨33032,2,37068⟩,⟨92245,1,38463⟩]
def c57 : List Block := [⟨642,1,2499⟩,⟨34824,2,38412⟩,⟨90453,1,37119⟩]
def c58 : List Block := [⟨642,1,2499⟩,⟨49160,2,61452⟩,⟨76117,1,63231⟩]
def c66 : List Block := [⟨1154,1,2883⟩,⟨49160,2,61452⟩,⟨76117,1,63231⟩]
def c69 : List Block := [⟨8194,2,12291⟩,⟨51541,1,63231⟩,⟨66696,1,52044⟩]
def c80 : List Block := [⟨10581,1,14079⟩,⟨49154,2,61443⟩]
def c81 : List Block := [⟨10581,1,14079⟩,⟨65536,2,49152⟩]
def c82 : List Block := [⟨10581,1,14079⟩,⟨114690,2,12291⟩]
def c83 : List Block := [⟨32768,2,36864⟩,⟨76117,1,63231⟩]
def c84 : List Block := [⟨32768,2,36864⟩,⟨90453,1,37119⟩]
def c85 : List Block := [⟨32768,2,36864⟩,⟨92503,1,38652⟩]
def covers := [c28,c42,c44,c46,c48,c56,c57,c58,c66,c69,c80,c81,c82,c83,c84,c85]
private def nodes : Array Node := #[.dual ⟨#[-1,-1,0,1,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[16,1,16,15,16,12,6,9,8,9,12,16,12,16,16,15,16],.dual ⟨#[-1,0,0,1,-1,0,1,0],0⟩,.palette #[11,10,11,3,11,12,6,10,11,12,10,11,12,16,14,14,16],.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,1],4096⟩,.palette #[14,13,14,16,14,5,6,10,11,12,10,11,12,13,14,14,16],.dual ⟨#[-1,1,0,0,-1,0,1,1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,1],0⟩,.pivot 15 [(⟨2,15,true⟩,9),(⟨3,15,false⟩,10),(⟨6,15,false⟩,11),(⟨9,15,false⟩,11)],.dual ⟨#[0,0,0,0,-1,0,1,1],8192⟩,.palette #[8,12,8,12,8,12,6,12,8,12,12,12,12,16,16,15,16]]
private def rows : List (Job × Nat) := [((c28,(.cut 0)),0),((c42,(.cut 0)),1),((c44,(.cut 0)),1),((c46,(.cut 0)),2),((c48,(.cut 0)),3),((c56,(.cut 0)),3),((c57,(.cut 0)),3),((c58,(.cut 0)),3),((c66,(.cut 1)),3),((c66,(.cut 3)),4),((c66,(.cut 5)),3),((c66,.anchor),5),((c66,.half),6),((c69,(.cut 1)),1),((c69,(.cut 3)),7),((c69,(.cut 5)),8),((c69,.anchor),5),((c69,.half),12),((c80,(.cut 0)),7),((c81,(.cut 0)),7),((c82,(.cut 0)),7),((c83,(.cut 0)),13),((c84,(.cut 0)),14),((c85,(.cut 0)),13)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.T28To85
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.T28To85.rejects
