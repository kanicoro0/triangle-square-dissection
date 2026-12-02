import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.T28To53
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c28 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨51541,1,190207⟩]
def c39 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨59477,1,177727⟩]
def c40 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨125013,1,13887⟩]
def c41 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨59477,1,177727⟩]
def c42 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨125013,1,13887⟩]
def c43 : List Block := [⟨258,2,12483⟩,⟨59477,1,177727⟩,⟨66184,1,166348⟩]
def c45 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨51541,1,190207⟩]
def c46 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
def c47 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨76117,1,218879⟩]
def c48 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨108885,1,198399⟩]
def c51 : List Block := [⟨642,1,2499⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
def c53 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨90453,1,119039⟩]
def covers := [c28,c39,c40,c41,c42,c43,c45,c46,c47,c48,c51,c53]
private def nodes : Array Node := #[.dual ⟨#[-1,-1,0,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[14,8,14,16,14,12,6,9,8,9,12,14,12,14,14,14,16],.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,-1,0],0⟩]
private def rows : List (Job × Nat) := [((c28,(.cut 0)),0),((c39,(.cut 0)),1),((c40,(.cut 0)),1),((c41,(.cut 0)),2),((c42,(.cut 0)),2),((c43,(.cut 0)),3),((c45,(.cut 0)),4),((c46,(.cut 0)),4),((c47,(.cut 0)),4),((c48,(.cut 0)),4),((c51,(.cut 0)),4),((c53,(.cut 0)),5)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.T28To53
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.T28To53.rejects
