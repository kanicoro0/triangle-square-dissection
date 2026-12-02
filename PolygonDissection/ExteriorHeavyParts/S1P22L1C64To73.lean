import PolygonDissection.ExteriorHeavyParts.S1P22L1Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C64To73
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨5184,1,7776⟩,⟨272,2,24984⟩,⟨644,1,4998⟩,⟨26667,1,27774⟩]
def c65 : List Block := [⟨320,2,25056⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨26667,1,27774⟩]
def c66 : List Block := [⟨704,1,5088⟩,⟨272,2,24984⟩,⟨5124,1,7686⟩,⟨26667,1,27774⟩]
def c67 : List Block := [⟨320,2,25056⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨26667,1,27774⟩]
def c68 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨258,2,24963⟩,⟨26669,1,27771⟩]
def c69 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨258,2,24963⟩,⟨26669,1,27771⟩]
def c70 : List Block := [⟨5184,1,7776⟩,⟨272,2,24984⟩,⟨642,1,4995⟩,⟨26669,1,27771⟩]
def c71 : List Block := [⟨320,2,25056⟩,⟨5136,1,7704⟩,⟨642,1,4995⟩,⟨26669,1,27771⟩]
def c72 : List Block := [⟨704,1,5088⟩,⟨272,2,24984⟩,⟨5122,1,7683⟩,⟨26669,1,27771⟩]
def c73 : List Block := [⟨320,2,25056⟩,⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨26669,1,27771⟩]
def covers := [c64,c65,c66,c67,c68,c69,c70,c71,c72,c73]
private def nodes : Array Node := #[.palette #[0,0,1,0,2,0,3,4,2,4,3,0,3,0,0],.palette #[0,0,1,0,2,0,3,4,3,4,2,0,2,0,0],.palette #[0,0,1,0,2,0,3,4,2,4,1,0,1,0,0],.palette #[0,0,1,0,2,0,3,4,3,4,1,0,1,0,0],.palette #[0,1,0,0,2,0,3,4,1,4,3,0,3,0,0],.palette #[0,1,0,0,2,0,3,4,1,4,2,0,2,0,0],.palette #[0,1,0,0,2,0,3,4,2,4,3,0,3,0,0],.palette #[0,1,0,0,2,0,3,4,3,4,2,0,2,0,0],.palette #[0,1,0,0,2,0,3,4,2,4,1,0,1,0,0],.palette #[0,1,0,0,2,0,3,4,3,4,1,0,1,0,0]]
private def rows : List (Job × Nat) := [((c64,(.cut 0)),0),((c65,(.cut 0)),1),((c66,(.cut 0)),2),((c67,(.cut 0)),3),((c68,(.cut 0)),4),((c69,(.cut 0)),5),((c70,(.cut 0)),6),((c71,(.cut 0)),7),((c72,(.cut 0)),8),((c73,(.cut 0)),9)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C64To73
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C64To73.rejects
