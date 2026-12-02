import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Cut5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨5122,1,3843⟩,⟨49429,1,12543⟩]
def c1 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩]
def c2 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩]
def c3 : List Block := [⟨2056,2,1548⟩,⟨57623,1,209148⟩]
def parts : List (List Block) := [c0,c1,c2,c3]
private def nodes : Array OddDual.Node := #[.palette #[15,1,15,13,15,13,13,13,15,13,12,13,12,13,14,15,13,13,13],.palette #[13,1,13,18,13,18,18,9,18,9,18,18,18,13,14,13,18,18,18],.palette #[13,1,13,18,13,18,18,10,18,18,10,18,18,13,14,13,18,18,18],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[13,1,13,3,13,18,18,18,13,18,18,11,18,13,14,13,18,18,18],.palette #[4,4,4,3,4,5,18,18,13,18,18,11,18,13,14,13,18,18,18],.palette #[8,8,8,3,8,12,18,12,8,12,12,11,12,13,14,13,18,18,18],.palette #[15,15,15,3,15,6,6,18,13,18,18,11,18,13,14,15,6,18,18],.palette #[15,15,15,3,15,6,6,6,15,6,6,11,6,13,14,15,6,17,18],.palette #[13,13,13,3,13,18,6,6,15,6,6,11,6,13,14,15,6,18,18],.palette #[13,13,13,3,13,18,6,18,13,18,18,11,18,13,14,15,16,18,18],.palette #[13,13,13,3,13,18,18,7,8,7,7,11,7,13,14,13,18,18,18]]
private def rows : List (OddDual.Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),1),((c2,(.cut 0)),2),((c3,.half),3),((c3,.anchor),4),((c3,(.cut 1)),5),((c3,(.cut 3)),6),((c3,(.cut 5)),7),((c3,(.cut 7)),8),((c3,(.cut 9)),9),((c3,(.cut 11)),10),((c3,(.cut 13)),11)]
private theorem valid : OddDual.jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : OddDual.Rejects record.model parts := OddDual.rejects_shared valid (by decide +kernel)
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Cut5
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Cut5.rejects
