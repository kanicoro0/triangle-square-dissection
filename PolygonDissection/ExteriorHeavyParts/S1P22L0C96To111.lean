import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C96To111
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c96 : List Block := [⟨704,1,5088⟩,⟨2052,2,44038⟩,⟨5394,1,32667⟩,⟨24617,1,49277⟩]
def c97 : List Block := [⟨656,1,5016⟩,⟨2052,2,44038⟩,⟨5442,1,32739⟩,⟨24617,1,49277⟩]
def c98 : List Block := [⟨704,1,5088⟩,⟨260,2,24966⟩,⟨7186,1,45595⟩,⟨24617,1,49277⟩]
def c99 : List Block := [⟨656,1,5016⟩,⟨260,2,24966⟩,⟨7234,1,45667⟩,⟨24617,1,49277⟩]
def c100 : List Block := [⟨5184,1,7776⟩,⟨2064,2,44056⟩,⟨644,1,4998⟩,⟨24875,1,41470⟩]
def c101 : List Block := [⟨2112,2,44128⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨24875,1,41470⟩]
def c102 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2052,2,44038⟩,⟨24875,1,41470⟩]
def c103 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2052,2,44038⟩,⟨24875,1,41470⟩]
def c104 : List Block := [⟨2112,2,44128⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨24875,1,41470⟩]
def c105 : List Block := [⟨704,1,5088⟩,⟨2064,2,44056⟩,⟨5124,1,7686⟩,⟨24875,1,41470⟩]
def c106 : List Block := [⟨5184,1,7776⟩,⟨2064,2,44056⟩,⟨642,1,4995⟩,⟨24877,1,41467⟩]
def c107 : List Block := [⟨2112,2,44128⟩,⟨5136,1,7704⟩,⟨642,1,4995⟩,⟨24877,1,41467⟩]
def c108 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2050,2,44035⟩,⟨24877,1,41467⟩]
def c109 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2050,2,44035⟩,⟨24877,1,41467⟩]
def c110 : List Block := [⟨2112,2,44128⟩,⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨24877,1,41467⟩]
def c111 : List Block := [⟨704,1,5088⟩,⟨2064,2,44056⟩,⟨5122,1,7683⟩,⟨24877,1,41467⟩]
def covers := [c96,c97,c98,c99,c100,c101,c102,c103,c104,c105,c106,c107,c108,c109,c110,c111]
private def nodes : Array Node := #[.palette #[0,1,2,0,1,0,3,4,1,4,1,2,1,0,5],.palette #[0,1,2,0,3,0,1,4,1,4,1,2,1,0,5],.palette #[0,1,2,0,1,0,3,4,2,4,1,1,1,0,5],.palette #[0,1,2,0,3,0,1,4,2,4,1,1,1,0,5],.palette #[0,0,1,0,2,0,3,1,0,1,4,2,4,0,5],.palette #[0,0,1,0,2,0,3,1,0,1,4,3,4,0,5],.palette #[0,0,1,0,2,0,3,2,0,2,4,1,4,0,5],.palette #[0,0,1,0,2,0,3,3,0,3,4,1,4,0,5],.palette #[0,0,1,0,2,0,3,2,0,2,4,3,4,0,5],.palette #[0,0,1,0,2,0,3,3,0,3,4,2,4,0,5],.palette #[0,1,0,0,2,0,3,1,0,1,4,2,4,0,5],.palette #[0,1,0,0,2,0,3,1,0,1,4,3,4,0,5],.palette #[0,1,0,0,2,0,3,2,0,2,4,1,4,0,5],.palette #[0,1,0,0,2,0,3,3,0,3,4,1,4,0,5],.palette #[0,1,0,0,2,0,3,2,0,2,4,3,4,0,5],.palette #[0,1,0,0,2,0,3,3,0,3,4,2,4,0,5]]
private def rows : List (Job × Nat) := [((c96,(.cut 0)),0),((c97,(.cut 0)),1),((c98,(.cut 0)),2),((c99,(.cut 0)),3),((c100,(.cut 0)),4),((c101,(.cut 0)),5),((c102,(.cut 0)),6),((c103,(.cut 0)),7),((c104,(.cut 0)),8),((c105,(.cut 0)),9),((c106,(.cut 0)),10),((c107,(.cut 0)),11),((c108,(.cut 0)),12),((c109,(.cut 0)),13),((c110,(.cut 0)),14),((c111,(.cut 0)),15)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C96To111
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C96To111.rejects
