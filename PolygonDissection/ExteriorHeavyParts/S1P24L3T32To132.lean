import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T32To132
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨5122,1,7683⟩,⟨10285,1,44155⟩]
def c34 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
def c112 : List Block := [⟨258,2,387⟩,⟨656,1,5016⟩,⟨10285,1,44155⟩]
def c113 : List Block := [⟨258,2,387⟩,⟨656,1,5016⟩,⟨26669,1,3195⟩]
def c114 : List Block := [⟨258,2,387⟩,⟨5136,1,7704⟩,⟨10285,1,44155⟩]
def c115 : List Block := [⟨258,2,387⟩,⟨5136,1,7704⟩,⟨26669,1,3195⟩]
def c116 : List Block := [⟨258,2,387⟩,⟨10285,1,44155⟩,⟨17040,1,45976⟩]
def c118 : List Block := [⟨272,2,408⟩,⟨642,1,4995⟩,⟨10285,1,44155⟩]
def c119 : List Block := [⟨272,2,408⟩,⟨642,1,4995⟩,⟨26669,1,3195⟩]
def c120 : List Block := [⟨272,2,408⟩,⟨644,1,4998⟩,⟨10283,1,44158⟩]
def c121 : List Block := [⟨272,2,408⟩,⟨644,1,4998⟩,⟨26667,1,3198⟩]
def c122 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨2089,1,27773⟩]
def c123 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨5184,1,7776⟩]
def c124 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨8898,1,54243⟩]
def c125 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨8900,1,54246⟩]
def c132 : List Block := [⟨272,2,408⟩,⟨10283,1,44158⟩,⟨17028,1,45958⟩]
def covers := [c32,c34,c112,c113,c114,c115,c116,c118,c119,c120,c121,c122,c123,c124,c125,c132]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[13,1,13,13,14,13,12,9,8,9,12,13,12,13,14],.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,1,0,1,1,2],.pivot 1 [(⟨1,9,true⟩,3),(⟨1,12,false⟩,3),(⟨1,15,true⟩,4)],.dual ⟨#[1,0,-1,0,-1,-1,1,-1],0⟩,.palette #[13,13,14,13,4,13,12,9,8,9,12,13,12,13,14]]
private def rows : List (Job × Nat) := [((c32,(.cut 0)),0),((c34,(.cut 0)),0),((c112,(.cut 0)),1),((c113,(.cut 0)),1),((c114,(.cut 0)),1),((c115,(.cut 0)),1),((c116,(.cut 0)),2),((c118,(.cut 0)),5),((c119,(.cut 0)),5),((c120,(.cut 0)),5),((c121,(.cut 0)),5),((c122,(.cut 0)),0),((c123,(.cut 0)),0),((c124,(.cut 0)),6),((c125,(.cut 0)),6),((c132,(.cut 0)),7)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t112 : RejectedPartition record.model := ⟨c112,rejects _ (by decide +kernel)⟩
def t113 : RejectedPartition record.model := ⟨c113,rejects _ (by decide +kernel)⟩
def t114 : RejectedPartition record.model := ⟨c114,rejects _ (by decide +kernel)⟩
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
def t118 : RejectedPartition record.model := ⟨c118,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t123 : RejectedPartition record.model := ⟨c123,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
def t125 : RejectedPartition record.model := ⟨c125,rejects _ (by decide +kernel)⟩
def t132 : RejectedPartition record.model := ⟨c132,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T32To132
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T32To132.rejects
