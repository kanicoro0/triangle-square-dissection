import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T140To161
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c140 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨18453,1,1599⟩]
def c141 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨26653,1,218675⟩]
def c142 : List Block := [⟨258,2,110787⟩,⟨1160,1,23372⟩,⟨26709,1,222783⟩]
def c143 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨18453,1,1599⟩]
def c144 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨26653,1,218675⟩]
def c145 : List Block := [⟨258,2,110787⟩,⟨8872,1,219644⟩,⟨18453,1,1599⟩]
def c146 : List Block := [⟨258,2,110787⟩,⟨8928,1,223728⟩,⟨18453,1,1599⟩]
def c149 : List Block := [⟨258,2,110787⟩,⟨26653,1,218675⟩,⟨33952,1,166768⟩]
def c152 : List Block := [⟨288,2,98544⟩,⟨642,1,14787⟩,⟨18453,1,1599⟩]
def c154 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨41610,1,125391⟩]
def c155 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨41666,1,121283⟩]
def c156 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨46090,1,126735⟩]
def c158 : List Block := [⟨320,2,123072⟩,⟨672,1,2544⟩,⟨18453,1,1599⟩]
def c159 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨26653,1,218675⟩]
def c160 : List Block := [⟨320,2,123072⟩,⟨5152,1,3888⟩,⟨18453,1,1599⟩]
def c161 : List Block := [⟨320,2,123072⟩,⟨8866,1,211443⟩,⟨18453,1,1599⟩]
def covers := [c140,c141,c142,c143,c144,c145,c146,c149,c152,c154,c155,c156,c158,c159,c160,c161]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 6 [(⟨0,6,true⟩,4),(⟨1,6,false⟩,4),(⟨4,6,true⟩,5),(⟨5,6,false⟩,5)],.dual ⟨#[1,1,-1,-1,-1,1,-1,1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,1,-1,1,-1],0⟩,.pivot 6 [(⟨0,6,true⟩,7),(⟨1,6,false⟩,7),(⟨4,6,true⟩,8),(⟨5,6,false⟩,8)],.pivot 8 [(⟨8,11,false⟩,6),(⟨8,12,true⟩,9),(⟨8,17,false⟩,6)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],515⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[4,13,4,13,4,5,6,13,8,13,6,11,6,13,14,13],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],524⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],133376⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65587⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,-1,1,0,0,1,0,0,0],0⟩]
private def rows : List (Job × Nat) := [((c140,(.cut 0)),0),((c141,(.cut 0)),0),((c142,(.cut 1)),1),((c142,(.cut 11)),2),((c142,(.cut 13)),3),((c142,(.cut 3)),3),((c142,(.cut 5)),2),((c142,(.cut 7)),3),((c142,(.cut 9)),3),((c142,.anchor),10),((c142,.half),11),((c143,(.cut 0)),12),((c144,(.cut 0)),12),((c145,(.cut 0)),13),((c146,(.cut 0)),0),((c149,(.cut 1)),0),((c149,(.cut 11)),3),((c149,(.cut 13)),3),((c149,(.cut 3)),3),((c149,(.cut 5)),0),((c149,(.cut 7)),2),((c149,(.cut 9)),2),((c149,.anchor),1),((c149,.half),14),((c152,(.cut 0)),15),((c154,(.cut 0)),16),((c155,(.cut 0)),15),((c156,(.cut 0)),17),((c158,(.cut 0)),0),((c159,(.cut 1)),15),((c159,(.cut 11)),2),((c159,(.cut 13)),15),((c159,(.cut 3)),3),((c159,(.cut 5)),15),((c159,(.cut 7)),3),((c159,(.cut 9)),15),((c159,.anchor),1),((c159,.half),14),((c160,(.cut 0)),12),((c161,(.cut 1)),18),((c161,(.cut 11)),19),((c161,(.cut 13)),17),((c161,(.cut 3)),17),((c161,(.cut 5)),19),((c161,(.cut 7)),20),((c161,(.cut 9)),20),((c161,.anchor),21),((c161,.half),22)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t140 : RejectedPartition record.model := ⟨c140,rejects _ (by decide +kernel)⟩
def t141 : RejectedPartition record.model := ⟨c141,rejects _ (by decide +kernel)⟩
def t142 : RejectedPartition record.model := ⟨c142,rejects _ (by decide +kernel)⟩
def t143 : RejectedPartition record.model := ⟨c143,rejects _ (by decide +kernel)⟩
def t144 : RejectedPartition record.model := ⟨c144,rejects _ (by decide +kernel)⟩
def t145 : RejectedPartition record.model := ⟨c145,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
def t152 : RejectedPartition record.model := ⟨c152,rejects _ (by decide +kernel)⟩
def t154 : RejectedPartition record.model := ⟨c154,rejects _ (by decide +kernel)⟩
def t155 : RejectedPartition record.model := ⟨c155,rejects _ (by decide +kernel)⟩
def t156 : RejectedPartition record.model := ⟨c156,rejects _ (by decide +kernel)⟩
def t158 : RejectedPartition record.model := ⟨c158,rejects _ (by decide +kernel)⟩
def t159 : RejectedPartition record.model := ⟨c159,rejects _ (by decide +kernel)⟩
def t160 : RejectedPartition record.model := ⟨c160,rejects _ (by decide +kernel)⟩
def t161 : RejectedPartition record.model := ⟨c161,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T140To161
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.T140To161.rejects
