import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT149To178
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c149 : List Block := [⟨648,1,2508⟩,⟨59415,1,26172⟩]
def c150 : List Block := [⟨648,1,2508⟩,⟨59477,1,13887⟩]
def c151 : List Block := [⟨704,1,27072⟩,⟨26647,1,190012⟩]
def c152 : List Block := [⟨704,1,27072⟩,⟨59415,1,26172⟩]
def c153 : List Block := [⟨906,1,14607⟩,⟨26709,1,177727⟩]
def c154 : List Block := [⟨906,1,14607⟩,⟨59477,1,13887⟩]
def c155 : List Block := [⟨936,1,2364⟩,⟨26647,1,190012⟩]
def c156 : List Block := [⟨936,1,2364⟩,⟨26709,1,177727⟩]
def c157 : List Block := [⟨936,1,2364⟩,⟨59415,1,26172⟩]
def c158 : List Block := [⟨936,1,2364⟩,⟨59477,1,13887⟩]
def c159 : List Block := [⟨968,1,26892⟩,⟨26647,1,190012⟩]
def c160 : List Block := [⟨968,1,26892⟩,⟨59415,1,26172⟩]
def c165 : List Block := [⟨2069,1,99903⟩,⟨57408,2,110592⟩]
def c166 : List Block := [⟨2069,1,99903⟩,⟨57610,2,123087⟩]
def c175 : List Block := [⟨2333,1,100083⟩,⟨57408,2,110592⟩]
def c178 : List Block := [⟨2389,1,124671⟩,⟨49152,2,184320⟩]
def covers := [c149,c150,c151,c152,c153,c154,c155,c156,c157,c158,c159,c160,c165,c166,c175,c178]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.palette #[13,3,13,3,13,15,13,9,9,9,15,13,15,13,13,15],.palette #[13,3,13,3,13,12,13,9,9,9,12,13,12,13,13,13],.palette #[13,13,13,5,13,5,15,9,9,9,15,13,15,13,13,15],.palette #[13,15,13,5,13,5,13,9,9,9,15,13,15,13,13,15],.palette #[13,13,13,5,13,5,6,9,9,9,6,13,6,13,13,13],.palette #[13,12,13,5,13,5,13,9,9,9,12,13,12,13,13,13],.palette #[13,13,13,6,13,15,6,9,9,9,15,13,15,13,13,15],.palette #[13,13,13,6,13,12,6,9,9,9,12,13,12,13,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,11),(⟨5,9,false⟩,11)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩]
private def rows : List (Job × Nat) := [((c149,(.cut 0)),0),((c150,(.cut 0)),0),((c151,(.cut 0)),1),((c152,(.cut 0)),1),((c153,(.cut 0)),2),((c154,(.cut 0)),3),((c155,(.cut 0)),4),((c156,(.cut 0)),5),((c157,(.cut 0)),6),((c158,(.cut 0)),7),((c159,(.cut 0)),8),((c160,(.cut 0)),9),((c165,(.cut 0)),10),((c166,(.cut 0)),12),((c175,(.cut 0)),10),((c178,(.cut 0)),13)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
def t150 : RejectedPartition record.model := ⟨c150,rejects _ (by decide +kernel)⟩
def t151 : RejectedPartition record.model := ⟨c151,rejects _ (by decide +kernel)⟩
def t152 : RejectedPartition record.model := ⟨c152,rejects _ (by decide +kernel)⟩
def t153 : RejectedPartition record.model := ⟨c153,rejects _ (by decide +kernel)⟩
def t154 : RejectedPartition record.model := ⟨c154,rejects _ (by decide +kernel)⟩
def t155 : RejectedPartition record.model := ⟨c155,rejects _ (by decide +kernel)⟩
def t156 : RejectedPartition record.model := ⟨c156,rejects _ (by decide +kernel)⟩
def t157 : RejectedPartition record.model := ⟨c157,rejects _ (by decide +kernel)⟩
def t158 : RejectedPartition record.model := ⟨c158,rejects _ (by decide +kernel)⟩
def t159 : RejectedPartition record.model := ⟨c159,rejects _ (by decide +kernel)⟩
def t160 : RejectedPartition record.model := ⟨c160,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
def t166 : RejectedPartition record.model := ⟨c166,rejects _ (by decide +kernel)⟩
def t175 : RejectedPartition record.model := ⟨c175,rejects _ (by decide +kernel)⟩
def t178 : RejectedPartition record.model := ⟨c178,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT149To178
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT149To178.rejects
