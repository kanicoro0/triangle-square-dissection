import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨66178,1,100803⟩,⟨2069,1,1599⟩]
def c1 : List Block := [⟨82562,1,113091⟩,⟨2069,1,1599⟩]
def c2 : List Block := [⟨90818,1,186819⟩,⟨2069,1,1599⟩]
def c3 : List Block := [⟨123530,1,190927⟩,⟨2069,1,1599⟩]
def parts : List (List Block) := [c0,c1,c2,c3]
private def nodes : Array OddDual.Node := #[.palette #[11,1,11,13,11,13,13,16,13,16,13,11,13,13,13,13,16,13],.palette #[11,1,11,13,11,13,13,16,13,16,13,11,13,13,16,13,16,13],.palette #[11,1,11,17,11,17,13,13,17,13,17,11,17,13,13,17,13,17],.palette #[11,3,11,3,11,17,17,13,17,13,17,11,17,13,13,13,13,17]]
private def rows : List (OddDual.Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),1),((c2,(.cut 0)),2),((c3,(.cut 0)),3)]
private theorem valid : OddDual.jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : OddDual.Rejects record.model parts := OddDual.rejects_shared valid (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut2
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut2.rejects
