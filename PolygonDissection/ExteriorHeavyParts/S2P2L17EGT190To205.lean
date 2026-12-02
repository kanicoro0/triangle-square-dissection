import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT190To205
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c190 : List Block := [⟨10583,1,186108⟩,⟨16384,2,20480⟩]
def c191 : List Block := [⟨10583,1,186108⟩,⟨32768,2,163840⟩]
def c193 : List Block := [⟨16384,2,20480⟩,⟨43351,1,22268⟩]
def c197 : List Block := [⟨26647,1,190012⟩,⟨33416,1,166348⟩]
def c198 : List Block := [⟨26647,1,190012⟩,⟨33472,1,190912⟩]
def c199 : List Block := [⟨26647,1,190012⟩,⟨33704,1,166204⟩]
def c200 : List Block := [⟨26647,1,190012⟩,⟨33736,1,190732⟩]
def c201 : List Block := [⟨26709,1,177727⟩,⟨33410,1,178627⟩]
def c202 : List Block := [⟨26709,1,177727⟩,⟨33416,1,166348⟩]
def c203 : List Block := [⟨26709,1,177727⟩,⟨33674,1,178447⟩]
def c204 : List Block := [⟨26709,1,177727⟩,⟨33704,1,166204⟩]
def c205 : List Block := [⟨26911,1,190192⟩,⟨32768,2,163840⟩]
def covers := [c190,c191,c193,c197,c198,c199,c200,c201,c202,c203,c204,c205]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.palette #[13,13,13,15,13,6,6,9,6,9,6,13,6,13,13,15],.palette #[13,13,13,12,13,12,15,9,12,9,12,13,12,13,13,15],.palette #[13,13,13,15,13,15,6,9,9,9,6,13,6,13,13,15],.palette #[13,13,13,15,13,12,15,9,9,9,12,13,12,13,13,15],.palette #[13,15,13,12,13,12,13,9,12,9,12,13,12,13,13,15],.palette #[13,12,13,15,13,12,13,9,12,9,12,13,12,13,13,15],.palette #[13,15,13,15,13,12,13,9,9,9,12,13,12,13,13,15],.palette #[13,12,13,15,13,15,13,9,9,9,12,13,12,13,13,15],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩]
private def rows : List (Job × Nat) := [((c190,(.cut 0)),0),((c191,(.cut 0)),1),((c193,(.cut 0)),0),((c197,(.cut 0)),2),((c198,(.cut 0)),3),((c199,(.cut 0)),4),((c200,(.cut 0)),5),((c201,(.cut 0)),6),((c202,(.cut 0)),7),((c203,(.cut 0)),8),((c204,(.cut 0)),9),((c205,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t190 : RejectedPartition record.model := ⟨c190,rejects _ (by decide +kernel)⟩
def t191 : RejectedPartition record.model := ⟨c191,rejects _ (by decide +kernel)⟩
def t193 : RejectedPartition record.model := ⟨c193,rejects _ (by decide +kernel)⟩
def t197 : RejectedPartition record.model := ⟨c197,rejects _ (by decide +kernel)⟩
def t198 : RejectedPartition record.model := ⟨c198,rejects _ (by decide +kernel)⟩
def t199 : RejectedPartition record.model := ⟨c199,rejects _ (by decide +kernel)⟩
def t200 : RejectedPartition record.model := ⟨c200,rejects _ (by decide +kernel)⟩
def t201 : RejectedPartition record.model := ⟨c201,rejects _ (by decide +kernel)⟩
def t202 : RejectedPartition record.model := ⟨c202,rejects _ (by decide +kernel)⟩
def t203 : RejectedPartition record.model := ⟨c203,rejects _ (by decide +kernel)⟩
def t204 : RejectedPartition record.model := ⟨c204,rejects _ (by decide +kernel)⟩
def t205 : RejectedPartition record.model := ⟨c205,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT190To205
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT190To205.rejects
