import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨122882,2,188419⟩,⟨2389,1,26367⟩]
def c1 : List Block := [⟨264,2,204⟩,⟨10263,1,198204⟩]
def c2 : List Block := [⟨648,1,2508⟩,⟨10263,1,198204⟩]
def c3 : List Block := [⟨642,1,2499⟩,⟨10325,1,222783⟩]
def parts : List (List Block) := [c0,c1,c2,c3]
private def nodes : Array OddDual.Node := #[.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[13,1,13,3,13,17,17,17,8,17,17,13,17,13,17,17,17,17],.palette #[4,4,4,3,4,5,17,17,8,17,17,13,17,13,17,17,17,17],.palette #[11,11,11,3,11,12,17,12,8,12,12,11,12,13,17,17,17,17],.palette #[4,4,4,3,4,5,6,17,8,17,17,13,17,13,6,6,17,17],.palette #[11,11,11,3,11,6,6,6,8,6,6,11,6,13,6,6,16,17],.palette #[13,13,13,3,13,17,6,6,8,6,6,11,6,13,6,6,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],35072⟩,.palette #[13,13,13,3,13,17,17,12,8,12,12,11,12,13,17,17,17,17],.palette #[13,13,13,3,13,17,17,9,17,9,17,13,17,13,17,17,17,17],.palette #[13,1,13,17,13,17,13,9,17,9,17,13,17,13,17,17,17,17]]
private def rows : List (OddDual.Job × Nat) := [((c0,(.cut 0)),0),((c1,.half),1),((c1,.anchor),2),((c1,(.cut 1)),3),((c1,(.cut 3)),4),((c1,(.cut 5)),5),((c1,(.cut 7)),6),((c1,(.cut 9)),7),((c1,(.cut 11)),8),((c1,(.cut 13)),9),((c2,(.cut 0)),10),((c3,(.cut 0)),11)]
private theorem valid : OddDual.jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : OddDual.Rejects record.model parts := OddDual.rejects_shared valid (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut4
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Cut4.rejects
