import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c1 : List Block := [⟨5122,1,3843⟩,⟨92245,1,185919⟩]
def c2 : List Block := [⟨648,1,2508⟩,⟨124951,1,190012⟩]
def c3 : List Block := [⟨642,1,2499⟩,⟨247829,1,222783⟩]
def parts : List (List Block) := [c0,c1,c2,c3]
private def nodes : Array OddDual.Node := #[.palette #[13,1,13,17,13,17,13,9,17,9,17,13,17,13,13,17,13,17],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[13,13,13,3,13,17,17,9,17,9,17,13,17,13,13,13,13,17],.palette #[17,1,17,13,17,13,13,9,13,9,13,17,13,13,17,17,17,17]]
private def rows : List (OddDual.Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),1),((c2,(.cut 0)),2),((c3,(.cut 0)),3)]
private theorem valid : OddDual.jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : OddDual.Rejects record.model parts := OddDual.rejects_shared valid (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut7
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut7.rejects
