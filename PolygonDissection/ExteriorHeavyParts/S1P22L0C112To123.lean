import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C112To123
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c112 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨260,2,24966⟩,⟨26667,1,27774⟩]
def c113 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨26667,1,27774⟩]
def c114 : List Block := [⟨5184,1,7776⟩,⟨272,2,24984⟩,⟨644,1,4998⟩,⟨26667,1,27774⟩]
def c115 : List Block := [⟨320,2,25056⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨26667,1,27774⟩]
def c116 : List Block := [⟨704,1,5088⟩,⟨272,2,24984⟩,⟨5124,1,7686⟩,⟨26667,1,27774⟩]
def c117 : List Block := [⟨320,2,25056⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨26667,1,27774⟩]
def c118 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨258,2,24963⟩,⟨26669,1,27771⟩]
def c119 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨258,2,24963⟩,⟨26669,1,27771⟩]
def c120 : List Block := [⟨5184,1,7776⟩,⟨272,2,24984⟩,⟨642,1,4995⟩,⟨26669,1,27771⟩]
def c121 : List Block := [⟨320,2,25056⟩,⟨5136,1,7704⟩,⟨642,1,4995⟩,⟨26669,1,27771⟩]
def c122 : List Block := [⟨704,1,5088⟩,⟨272,2,24984⟩,⟨5122,1,7683⟩,⟨26669,1,27771⟩]
def c123 : List Block := [⟨320,2,25056⟩,⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨26669,1,27771⟩]
def covers := [c112,c113,c114,c115,c116,c117,c118,c119,c120,c121,c122,c123]
private def nodes : Array Node := #[.palette #[0,0,1,0,2,0,3,4,1,4,3,0,3,0,5],.palette #[0,0,1,0,2,0,3,4,1,4,2,0,2,0,5],.palette #[0,0,1,0,2,0,3,4,2,4,3,0,3,0,5],.palette #[0,0,1,0,2,0,3,4,3,4,2,0,2,0,5],.palette #[0,0,1,0,2,0,3,4,2,4,1,0,1,0,5],.palette #[0,0,1,0,2,0,3,4,3,4,1,0,1,0,5],.palette #[0,1,0,0,2,0,3,4,1,4,3,0,3,0,5],.palette #[0,1,0,0,2,0,3,4,1,4,2,0,2,0,5],.palette #[0,1,0,0,2,0,3,4,2,4,3,0,3,0,5],.palette #[0,1,0,0,2,0,3,4,3,4,2,0,2,0,5],.palette #[0,1,0,0,2,0,3,4,2,4,1,0,1,0,5],.palette #[0,1,0,0,2,0,3,4,3,4,1,0,1,0,5]]
private def rows : List (Job × Nat) := [((c112,(.cut 0)),0),((c113,(.cut 0)),1),((c114,(.cut 0)),2),((c115,(.cut 0)),3),((c116,(.cut 0)),4),((c117,(.cut 0)),5),((c118,(.cut 0)),6),((c119,(.cut 0)),7),((c120,(.cut 0)),8),((c121,(.cut 0)),9),((c122,(.cut 0)),10),((c123,(.cut 0)),11)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C112To123
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C112To123.rejects
