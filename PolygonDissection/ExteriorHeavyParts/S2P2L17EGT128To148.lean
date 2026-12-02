import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT128To148
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c128 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33984,1,191296⟩]
def c129 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨37952,1,192256⟩]
def c130 : List Block := [⟨8256,2,221184⟩,⟨18453,1,120383⟩,⟨33410,1,178627⟩]
def c131 : List Block := [⟨8256,2,221184⟩,⟨18453,1,120383⟩,⟨33674,1,178447⟩]
def c132 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨33410,1,178627⟩]
def c134 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨37890,1,179971⟩]
def c135 : List Block := [⟨8458,2,209103⟩,⟨18453,1,120383⟩,⟨33952,1,166768⟩]
def c136 : List Block := [⟨8520,2,221388⟩,⟨18453,1,120383⟩,⟨33952,1,166768⟩]
def c137 : List Block := [⟨8842,1,211407⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
def c138 : List Block := [⟨8904,1,223692⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
def c139 : List Block := [⟨9384,1,199548⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
def c140 : List Block := [⟨9384,1,199548⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
def c145 : List Block := [⟨642,1,14787⟩,⟨26709,1,177727⟩]
def c146 : List Block := [⟨642,1,14787⟩,⟨59477,1,13887⟩]
def c147 : List Block := [⟨648,1,2508⟩,⟨26647,1,190012⟩]
def c148 : List Block := [⟨648,1,2508⟩,⟨26709,1,177727⟩]
def covers := [c128,c129,c130,c131,c132,c134,c135,c136,c137,c138,c139,c140,c145,c146,c147,c148]
private def nodes : Array Node := #[.palette #[4,13,4,4,4,5,15,15,14,12,15,14,12,13,14,15],.palette #[11,13,11,11,11,5,15,10,11,12,10,11,12,13,11,15],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,0,0,2,3,4,0,2,4,0,2,1,0,3],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.pivot 9 [(⟨6,9,false⟩,4),(⟨9,14,true⟩,5)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.pivot 9 [(⟨9,14,true⟩,7)],.palette #[11,15,11,12,11,12,13,9,12,9,12,11,12,13,11,15],.palette #[14,15,14,15,14,12,13,9,9,9,12,14,12,13,14,15],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,11),(⟨5,9,false⟩,11)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,13),(⟨5,6,false⟩,13)],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 12 [(⟨0,12,true⟩,17),(⟨1,12,false⟩,17),(⟨2,12,true⟩,18),(⟨3,12,false⟩,18),(⟨12,16,false⟩,18)],.pivot 0 [(⟨0,10,false⟩,17),(⟨0,12,true⟩,17)],.pivot 0 [(⟨0,2,false⟩,2),(⟨0,16,true⟩,12)],.pivot 1 [(⟨1,3,false⟩,21),(⟨1,16,false⟩,12)],.pivot 2 [(⟨2,14,false⟩,12),(⟨2,16,true⟩,12)],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 9 [(⟨2,9,true⟩,24),(⟨3,9,false⟩,24),(⟨4,9,true⟩,17),(⟨5,9,false⟩,17)],.pivot 0 [(⟨0,12,true⟩,25),(⟨0,15,false⟩,25)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.pivot 0 [(⟨0,10,false⟩,25),(⟨0,12,true⟩,25)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩]
private def rows : List (Job × Nat) := [((c128,(.cut 1)),0),((c128,(.cut 13)),1),((c128,(.cut 3)),2),((c128,.anchor),3),((c128,.half),6),((c129,(.cut 0)),8),((c130,(.cut 0)),9),((c131,(.cut 0)),10),((c132,(.cut 0)),12),((c134,(.cut 0)),14),((c135,(.cut 1)),15),((c135,(.cut 13)),7),((c135,(.cut 3)),7),((c135,.anchor),16),((c135,.half),19),((c136,(.cut 1)),15),((c136,(.cut 13)),7),((c136,(.cut 3)),11),((c136,.anchor),16),((c136,.half),20),((c137,(.cut 0)),22),((c138,(.cut 0)),23),((c139,(.cut 1)),15),((c139,(.cut 13)),7),((c139,(.cut 3)),7),((c139,.anchor),16),((c139,.half),26),((c140,(.cut 1)),15),((c140,(.cut 13)),7),((c140,(.cut 3)),27),((c140,.anchor),16),((c140,.half),28),((c145,(.cut 0)),29),((c146,(.cut 0)),29),((c147,(.cut 0)),30),((c148,(.cut 0)),30)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t128 : RejectedPartition record.model := ⟨c128,rejects _ (by decide +kernel)⟩
def t129 : RejectedPartition record.model := ⟨c129,rejects _ (by decide +kernel)⟩
def t130 : RejectedPartition record.model := ⟨c130,rejects _ (by decide +kernel)⟩
def t131 : RejectedPartition record.model := ⟨c131,rejects _ (by decide +kernel)⟩
def t132 : RejectedPartition record.model := ⟨c132,rejects _ (by decide +kernel)⟩
def t134 : RejectedPartition record.model := ⟨c134,rejects _ (by decide +kernel)⟩
def t135 : RejectedPartition record.model := ⟨c135,rejects _ (by decide +kernel)⟩
def t136 : RejectedPartition record.model := ⟨c136,rejects _ (by decide +kernel)⟩
def t137 : RejectedPartition record.model := ⟨c137,rejects _ (by decide +kernel)⟩
def t138 : RejectedPartition record.model := ⟨c138,rejects _ (by decide +kernel)⟩
def t139 : RejectedPartition record.model := ⟨c139,rejects _ (by decide +kernel)⟩
def t140 : RejectedPartition record.model := ⟨c140,rejects _ (by decide +kernel)⟩
def t145 : RejectedPartition record.model := ⟨c145,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t147 : RejectedPartition record.model := ⟨c147,rejects _ (by decide +kernel)⟩
def t148 : RejectedPartition record.model := ⟨c148,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT128To148
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT128To148.rejects
