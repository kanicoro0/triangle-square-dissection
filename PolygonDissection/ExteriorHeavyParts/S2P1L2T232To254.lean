import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T232To254
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c232 : List Block := [⟨5152,1,3888⟩,⟨18453,1,1599⟩,⟨41226,2,24783⟩]
def c233 : List Block := [⟨5152,1,3888⟩,⟨24597,1,196671⟩,⟨35082,2,222927⟩]
def c241 : List Block := [⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨33674,1,223503⟩]
def c242 : List Block := [⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨33730,1,219395⟩]
def c248 : List Block := [⟨8458,2,188623⟩,⟨18453,1,1599⟩,⟨33440,1,166384⟩]
def c249 : List Block := [⟨8458,2,188623⟩,⟨18453,1,1599⟩,⟨37920,1,167728⟩]
def c250 : List Block := [⟨8514,2,184515⟩,⟨18453,1,1599⟩,⟨33416,1,186828⟩]
def c252 : List Block := [⟨9130,1,190783⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
def c253 : List Block := [⟨9186,1,186675⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
def c254 : List Block := [⟨13610,1,192511⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
def covers := [c232,c233,c241,c242,c248,c249,c250,c252,c253,c254]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[4,15,4,15,4,5,6,15,15,15,6,11,6,13,14,15],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],133376⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[4,13,4,13,4,13,6,13,13,13,6,11,6,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],524⟩,.dual ⟨#[1,-1,0,1,-1,0,-1,-1,-1],0⟩,.dual ⟨#[-1,1,0,1,-1,0,-1,-1,-1],0⟩,.pivot 15 [(⟨0,15,false⟩,8),(⟨1,15,true⟩,8),(⟨2,15,false⟩,9),(⟨3,15,true⟩,9)],.pivot 13 [(⟨8,13,true⟩,10),(⟨11,13,false⟩,10)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65587⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,-1,1,0,0,1,0,0,0],0⟩]
private def rows : List (Job × Nat) := [((c232,(.cut 0)),0),((c233,(.cut 0)),1),((c241,(.cut 0)),2),((c242,(.cut 0)),3),((c248,(.cut 0)),1),((c249,(.cut 0)),4),((c250,(.cut 0)),5),((c252,(.cut 0)),6),((c253,(.cut 1)),7),((c253,(.cut 11)),11),((c253,(.cut 13)),12),((c253,(.cut 3)),12),((c253,(.cut 5)),11),((c253,(.cut 7)),13),((c253,(.cut 9)),13),((c253,.anchor),14),((c253,.half),15),((c254,(.cut 0)),12)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t232 : RejectedPartition record.model := ⟨c232,rejects _ (by decide +kernel)⟩
def t233 : RejectedPartition record.model := ⟨c233,rejects _ (by decide +kernel)⟩
def t241 : RejectedPartition record.model := ⟨c241,rejects _ (by decide +kernel)⟩
def t242 : RejectedPartition record.model := ⟨c242,rejects _ (by decide +kernel)⟩
def t248 : RejectedPartition record.model := ⟨c248,rejects _ (by decide +kernel)⟩
def t249 : RejectedPartition record.model := ⟨c249,rejects _ (by decide +kernel)⟩
def t250 : RejectedPartition record.model := ⟨c250,rejects _ (by decide +kernel)⟩
def t252 : RejectedPartition record.model := ⟨c252,rejects _ (by decide +kernel)⟩
def t253 : RejectedPartition record.model := ⟨c253,rejects _ (by decide +kernel)⟩
def t254 : RejectedPartition record.model := ⟨c254,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T232To254
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T232To254.rejects
