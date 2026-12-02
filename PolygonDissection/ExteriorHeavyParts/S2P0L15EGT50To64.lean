import PolygonDissection.ExteriorHeavyParts.S2P0L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGT50To64
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c50 : List Block := [⟨24917,1,184575⟩,⟨72714,1,166159⟩]
def c51 : List Block := [⟨24917,1,184575⟩,⟨103426,1,188163⟩]
def c52 : List Block := [⟨24917,1,184575⟩,⟨105482,1,186639⟩]
def c53 : List Block := [⟨26967,1,186108⟩,⟨32768,2,20480⟩]
def c54 : List Block := [⟨26967,1,186108⟩,⟨65536,2,163840⟩]
def c56 : List Block := [⟨32768,2,20480⟩,⟨76117,1,218879⟩]
def c58 : List Block := [⟨37890,1,24323⟩,⟨90453,1,20735⟩]
def c59 : List Block := [⟨39946,1,22799⟩,⟨90453,1,20735⟩]
def c61 : List Block := [⟨57685,1,164095⟩,⟨70658,1,167683⟩]
def c62 : List Block := [⟨57685,1,164095⟩,⟨72714,1,166159⟩]
def c63 : List Block := [⟨59477,1,177727⟩,⟨66178,1,166339⟩]
def c64 : List Block := [⟨59477,1,177727⟩,⟨66442,1,178447⟩]
def covers := [c50,c51,c52,c53,c54,c56,c58,c59,c61,c62,c63,c64]
private def nodes : Array Node := #[.palette #[14,16,14,16,14,15,6,15,14,15,12,12,12,14,14,15,16],.palette #[14,16,14,11,14,11,6,11,14,11,12,11,12,14,14,16,16],.palette #[14,16,14,16,14,9,6,9,14,9,12,12,12,14,14,16,16],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.palette #[14,15,14,11,14,11,6,11,14,11,12,11,12,14,14,15,14],.palette #[14,15,14,15,14,9,6,9,14,9,12,12,12,14,14,15,14],.palette #[14,16,14,11,14,11,6,11,14,11,12,11,12,14,14,14,16],.palette #[14,16,14,16,14,9,6,9,14,9,12,12,12,14,14,14,16],.palette #[14,16,14,12,14,12,6,9,12,9,12,14,12,14,14,14,16],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,11),(⟨5,9,false⟩,11)]]
private def rows : List (Job × Nat) := [((c50,(.cut 0)),0),((c51,(.cut 0)),1),((c52,(.cut 0)),2),((c53,(.cut 0)),3),((c54,(.cut 0)),4),((c56,(.cut 0)),5),((c58,(.cut 0)),6),((c59,(.cut 0)),7),((c61,(.cut 0)),8),((c62,(.cut 0)),9),((c63,(.cut 0)),10),((c64,(.cut 0)),12)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGT50To64
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGT50To64.rejects
