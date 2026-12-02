import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩]
def c1 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩]
def c2 : List Block := [⟨8200,2,196620⟩,⟨18711,1,14076⟩]
def c3 : List Block := [⟨264,2,204⟩,⟨26647,1,210492⟩]
def parts : List (List Block) := [c0,c1,c2,c3]
private def nodes : Array OddDual.Node := #[.palette #[14,1,14,13,14,13,13,9,13,9,13,14,13,13,14,13,13,13],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[14,1,14,3,14,17,17,17,14,17,17,14,17,13,14,17,17,17],.palette #[4,4,4,3,4,5,17,17,14,17,17,14,17,13,14,17,17,17],.palette #[11,11,11,3,11,12,17,12,11,12,12,11,12,13,14,17,17,17],.palette #[14,14,14,3,14,6,6,17,11,17,17,11,17,13,14,6,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],18688⟩,.palette #[4,4,4,3,4,5,6,6,14,6,6,14,6,13,14,6,17,17],.palette #[11,11,11,3,11,17,6,17,11,17,17,11,17,13,14,15,17,17],.palette #[14,14,14,3,14,17,17,12,11,12,12,11,12,13,14,17,17,17],.palette #[13,1,13,3,13,17,17,17,8,17,17,13,17,13,13,17,17,17],.palette #[4,4,4,3,4,5,17,17,8,17,17,13,17,13,13,17,17,17],.palette #[11,11,11,3,11,12,17,12,8,12,12,11,12,13,13,17,17,17],.palette #[14,14,14,3,14,6,6,17,8,17,17,13,17,13,14,6,17,17],.palette #[14,14,14,3,14,6,6,6,8,6,6,14,6,13,14,6,16,17],.palette #[13,13,13,3,13,17,6,6,8,6,6,14,6,13,14,6,17,17],.palette #[13,13,13,3,13,17,6,17,8,17,17,13,17,13,14,15,17,17],.palette #[13,13,13,3,13,17,17,12,8,12,12,11,12,13,13,17,17,17]]
private def rows : List (OddDual.Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),1),((c2,.half),2),((c2,.anchor),3),((c2,(.cut 1)),4),((c2,(.cut 3)),5),((c2,(.cut 5)),6),((c2,(.cut 7)),7),((c2,(.cut 9)),8),((c2,(.cut 11)),9),((c2,(.cut 13)),10),((c3,.half),2),((c3,.anchor),11),((c3,(.cut 1)),12),((c3,(.cut 3)),13),((c3,(.cut 5)),14),((c3,(.cut 7)),15),((c3,(.cut 9)),16),((c3,(.cut 11)),17),((c3,(.cut 13)),18)]
private theorem valid : OddDual.jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : OddDual.Rejects record.model parts := OddDual.rejects_shared valid (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut5
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut5.rejects
