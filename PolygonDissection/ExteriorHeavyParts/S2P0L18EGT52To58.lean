import PolygonDissection.ExteriorHeavyParts.S2P0L18Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGT52To58
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c52 : List Block := [⟨39946,1,121103⟩,⟨90453,1,119039⟩]
def c53 : List Block := [⟨51541,1,190207⟩,⟨65536,2,163840⟩]
def c55 : List Block := [⟨57685,1,164095⟩,⟨70658,1,167683⟩]
def c56 : List Block := [⟨57685,1,164095⟩,⟨72714,1,166159⟩]
def c57 : List Block := [⟨59477,1,177727⟩,⟨66178,1,166339⟩]
def c58 : List Block := [⟨59477,1,177727⟩,⟨66442,1,178447⟩]
def covers := [c52,c53,c55,c56,c57,c58]
private def nodes : Array Node := #[.palette #[14,15,14,15,14,9,6,9,14,9,12,12,12,14,14,15,14],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.palette #[14,16,14,11,14,11,6,11,14,11,12,11,12,14,14,14,16],.palette #[14,16,14,16,14,9,6,9,14,9,12,12,12,14,14,14,16],.palette #[14,16,14,12,14,12,6,9,12,9,12,14,12,14,14,14,16],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,5),(⟨5,9,false⟩,5)]]
private def rows : List (Job × Nat) := [((c52,(.cut 0)),0),((c53,(.cut 0)),1),((c55,(.cut 0)),2),((c56,(.cut 0)),3),((c57,(.cut 0)),4),((c58,(.cut 0)),6)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGT52To58
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGT52To58.rejects
