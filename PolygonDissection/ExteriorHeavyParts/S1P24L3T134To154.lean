import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T134To154
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c134 : List Block := [⟨272,2,408⟩,⟨10285,1,44155⟩,⟨17026,1,45955⟩]
def c138 : List Block := [⟨642,1,4995⟩,⟨10285,1,44155⟩,⟨16384,2,40960⟩]
def c139 : List Block := [⟨642,1,4995⟩,⟨10285,1,44155⟩,⟨16656,2,41368⟩]
def c140 : List Block := [⟨642,1,4995⟩,⟨10285,1,44155⟩,⟨16704,2,41440⟩]
def c143 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨8194,2,49155⟩]
def c144 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨8196,2,49158⟩]
def c145 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨16642,2,41347⟩]
def c146 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨24838,2,24965⟩]
def c147 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c148 : List Block := [⟨656,1,5016⟩,⟨10283,1,44158⟩,⟨16384,2,40960⟩]
def c149 : List Block := [⟨656,1,5016⟩,⟨10283,1,44158⟩,⟨16644,2,41350⟩]
def c150 : List Block := [⟨656,1,5016⟩,⟨10285,1,44155⟩,⟨16384,2,40960⟩]
def c151 : List Block := [⟨656,1,5016⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
def c152 : List Block := [⟨914,1,4635⟩,⟨10285,1,44155⟩,⟨16384,2,40960⟩]
def c153 : List Block := [⟨916,1,4638⟩,⟨10283,1,44158⟩,⟨16384,2,40960⟩]
def c154 : List Block := [⟨976,1,4728⟩,⟨2089,1,27773⟩,⟨8194,2,49155⟩]
def covers := [c134,c138,c139,c140,c143,c144,c145,c146,c147,c148,c149,c150,c151,c152,c153,c154]
private def nodes : Array Node := #[.palette #[13,14,13,13,4,13,12,9,8,9,12,13,12,13,14],.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,1,0,1,1,2],.pivot 1 [(⟨1,9,true⟩,1),(⟨1,12,false⟩,1),(⟨1,15,true⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0],8⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.palette #[13,4,13,13,4,13,12,9,9,9,12,13,12,13,14],.dual ⟨#[1,-1,0,0,-1,0,1,-1],1⟩,.palette #[11,13,14,11,6,11,6,9,9,9,14,11,14,13,14]]
private def rows : List (Job × Nat) := [((c134,(.cut 0)),0),((c138,(.cut 0)),3),((c139,(.cut 0)),3),((c140,(.cut 0)),3),((c143,(.cut 0)),4),((c144,(.cut 0)),4),((c145,(.cut 0)),5),((c146,(.cut 0)),5),((c147,(.cut 0)),6),((c148,(.cut 0)),4),((c149,(.cut 0)),5),((c150,(.cut 0)),4),((c151,(.cut 0)),6),((c152,(.cut 0)),7),((c153,(.cut 0)),8),((c154,(.cut 0)),9)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t134 : RejectedPartition record.model := ⟨c134,rejects _ (by decide +kernel)⟩
def t138 : RejectedPartition record.model := ⟨c138,rejects _ (by decide +kernel)⟩
def t139 : RejectedPartition record.model := ⟨c139,rejects _ (by decide +kernel)⟩
def t140 : RejectedPartition record.model := ⟨c140,rejects _ (by decide +kernel)⟩
def t143 : RejectedPartition record.model := ⟨c143,rejects _ (by decide +kernel)⟩
def t144 : RejectedPartition record.model := ⟨c144,rejects _ (by decide +kernel)⟩
def t145 : RejectedPartition record.model := ⟨c145,rejects _ (by decide +kernel)⟩
def t146 : RejectedPartition record.model := ⟨c146,rejects _ (by decide +kernel)⟩
def t147 : RejectedPartition record.model := ⟨c147,rejects _ (by decide +kernel)⟩
def t148 : RejectedPartition record.model := ⟨c148,rejects _ (by decide +kernel)⟩
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
def t150 : RejectedPartition record.model := ⟨c150,rejects _ (by decide +kernel)⟩
def t151 : RejectedPartition record.model := ⟨c151,rejects _ (by decide +kernel)⟩
def t152 : RejectedPartition record.model := ⟨c152,rejects _ (by decide +kernel)⟩
def t153 : RejectedPartition record.model := ⟨c153,rejects _ (by decide +kernel)⟩
def t154 : RejectedPartition record.model := ⟨c154,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T134To154
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T134To154.rejects
