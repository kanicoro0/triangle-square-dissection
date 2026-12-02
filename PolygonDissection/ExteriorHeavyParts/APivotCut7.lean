import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Cut7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨642,1,2499⟩,⟨188757,1,184575⟩]
def c1 : List Block := [⟨642,1,2499⟩,⟨253973,1,188479⟩]
def c2 : List Block := [⟨1154,1,2883⟩,⟨253973,1,188479⟩]
def c3 : List Block := [⟨642,1,2499⟩,⟨508181,1,221439⟩]
def parts : List (List Block) := [c0,c1,c2,c3]
private def nodes : Array OddDual.Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.palette #[13,1,13,18,13,18,18,9,12,9,12,12,12,13,14,13,13,13,18],.palette #[13,1,13,18,13,18,18,10,12,12,10,12,12,13,14,13,13,13,18]]
private def rows : List (OddDual.Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),1),((c2,(.cut 0)),2),((c3,(.cut 0)),0)]
private theorem valid : OddDual.jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : OddDual.Rejects record.model parts := OddDual.rejects_shared valid (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Cut7
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Cut7.rejects
