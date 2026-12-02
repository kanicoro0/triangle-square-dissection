import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.T54To82
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c54 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨92509,1,22259⟩]
def c55 : List Block := [⟨642,1,2499⟩,⟨34824,2,120332⟩,⟨90453,1,119039⟩]
def c56 : List Block := [⟨642,1,2499⟩,⟨49160,2,217100⟩,⟨76117,1,218879⟩]
def c57 : List Block := [⟨642,1,2499⟩,⟨51541,1,190207⟩,⟨73736,2,188428⟩]
def c58 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩,⟨65800,2,176332⟩]
def c59 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
def c69 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66696,1,166732⟩]
def c80 : List Block := [⟨26967,1,186108⟩,⟨32768,2,20480⟩]
def c82 : List Block := [⟨32768,2,20480⟩,⟨76117,1,218879⟩]
def covers := [c54,c55,c56,c57,c58,c59,c69,c80,c82]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,-1,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,-1],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.palette #[14,13,14,16,14,5,6,10,14,12,10,14,12,13,14,14,16],.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],32⟩,.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],16⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨4,15,false⟩,6),(⟨5,15,true⟩,7),(⟨7,15,false⟩,8)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.pivot 15 [(⟨2,15,false⟩,12),(⟨3,15,true⟩,13),(⟨6,15,true⟩,8)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩]
private def rows : List (Job × Nat) := [((c54,(.cut 0)),0),((c55,(.cut 0)),1),((c56,(.cut 0)),1),((c57,(.cut 0)),1),((c58,(.cut 0)),1),((c59,(.cut 0)),2),((c69,(.cut 1)),3),((c69,(.cut 11)),4),((c69,(.cut 13)),5),((c69,(.cut 3)),9),((c69,(.cut 5)),3),((c69,(.cut 7)),10),((c69,(.cut 9)),4),((c69,.anchor),11),((c69,.half),14),((c80,(.cut 0)),10),((c82,(.cut 0)),15)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.T54To82
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.T54To82.rejects
