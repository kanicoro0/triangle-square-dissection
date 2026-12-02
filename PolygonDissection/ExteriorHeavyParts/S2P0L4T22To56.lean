import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.T22To56
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c22 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨18773,1,190207⟩]
def c33 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨26709,1,177727⟩]
def c34 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨59477,1,13887⟩]
def c35 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨26709,1,177727⟩]
def c36 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨59477,1,13887⟩]
def c37 : List Block := [⟨258,2,12483⟩,⟨26709,1,177727⟩,⟨33416,1,166348⟩]
def c39 : List Block := [⟨642,1,2499⟩,⟨2056,2,99852⟩,⟨57685,1,98559⟩]
def c40 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩]
def c41 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨51541,1,26367⟩]
def c42 : List Block := [⟨642,1,2499⟩,⟨16392,2,217100⟩,⟨43349,1,218879⟩]
def c44 : List Block := [⟨642,1,2499⟩,⟨18773,1,190207⟩,⟨40968,2,188428⟩]
def c45 : List Block := [⟨642,1,2499⟩,⟨26709,1,177727⟩,⟨32768,2,163840⟩]
def c46 : List Block := [⟨642,1,2499⟩,⟨26709,1,177727⟩,⟨33032,2,176332⟩]
def c47 : List Block := [⟨642,1,2499⟩,⟨26973,1,165619⟩,⟨32768,2,163840⟩]
def c55 : List Block := [⟨2050,2,99843⟩,⟨5128,1,3852⟩,⟨57685,1,98559⟩]
def c56 : List Block := [⟨5122,1,3843⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩]
def covers := [c22,c33,c34,c35,c36,c37,c39,c40,c41,c42,c44,c45,c46,c47,c55,c56]
private def nodes : Array Node := #[.dual ⟨#[-1,-1,0,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[13,8,13,15,13,12,6,9,8,9,12,13,12,13,13,15],.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩]
private def rows : List (Job × Nat) := [((c22,(.cut 0)),0),((c33,(.cut 0)),1),((c34,(.cut 0)),1),((c35,(.cut 0)),2),((c36,(.cut 0)),2),((c37,(.cut 0)),3),((c39,(.cut 0)),4),((c40,(.cut 0)),4),((c41,(.cut 0)),4),((c42,(.cut 0)),4),((c44,(.cut 0)),4),((c45,(.cut 0)),4),((c46,(.cut 0)),4),((c47,(.cut 0)),4),((c55,(.cut 0)),1),((c56,(.cut 0)),5)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.T22To56
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.T22To56.rejects
