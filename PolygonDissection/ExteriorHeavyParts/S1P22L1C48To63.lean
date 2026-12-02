import PolygonDissection.ExteriorHeavyParts.S1P22L1Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C48To63
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c48 : List Block := [⟨1216,1,5856⟩,⟨4624,1,6936⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c49 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c50 : List Block := [⟨5184,1,7776⟩,⟨2064,2,3096⟩,⟨644,1,4998⟩,⟨24875,1,510⟩]
def c51 : List Block := [⟨2112,2,3168⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨24875,1,510⟩]
def c52 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2052,2,3078⟩,⟨24875,1,510⟩]
def c53 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2052,2,3078⟩,⟨24875,1,510⟩]
def c54 : List Block := [⟨2112,2,3168⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨24875,1,510⟩]
def c55 : List Block := [⟨704,1,5088⟩,⟨2064,2,3096⟩,⟨5124,1,7686⟩,⟨24875,1,510⟩]
def c56 : List Block := [⟨5184,1,7776⟩,⟨2064,2,3096⟩,⟨642,1,4995⟩,⟨24877,1,507⟩]
def c57 : List Block := [⟨2112,2,3168⟩,⟨5136,1,7704⟩,⟨642,1,4995⟩,⟨24877,1,507⟩]
def c58 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2050,2,3075⟩,⟨24877,1,507⟩]
def c59 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2050,2,3075⟩,⟨24877,1,507⟩]
def c60 : List Block := [⟨2112,2,3168⟩,⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨24877,1,507⟩]
def c61 : List Block := [⟨704,1,5088⟩,⟨2064,2,3096⟩,⟨5122,1,7683⟩,⟨24877,1,507⟩]
def c62 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨260,2,24966⟩,⟨26667,1,27774⟩]
def c63 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨26667,1,27774⟩]
def covers := [c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.palette #[0,0,1,0,2,0,3,1,0,1,4,5,4,0,0],.palette #[0,0,1,0,2,0,3,2,0,2,4,5,4,0,0],.palette #[0,0,1,0,2,0,3,3,0,3,4,5,4,0,0],.palette #[0,1,0,0,2,0,3,1,0,1,4,5,4,0,0],.palette #[0,1,0,0,2,0,3,2,0,2,4,5,4,0,0],.palette #[0,1,0,0,2,0,3,3,0,3,4,5,4,0,0],.palette #[0,0,1,0,2,0,3,4,1,4,3,0,3,0,0],.palette #[0,0,1,0,2,0,3,4,1,4,2,0,2,0,0]]
private def rows : List (Job × Nat) := [((c48,(.cut 0)),0),((c49,(.cut 0)),0),((c50,(.cut 0)),1),((c51,(.cut 0)),1),((c52,(.cut 0)),2),((c53,(.cut 0)),3),((c54,(.cut 0)),2),((c55,(.cut 0)),3),((c56,(.cut 0)),4),((c57,(.cut 0)),4),((c58,(.cut 0)),5),((c59,(.cut 0)),6),((c60,(.cut 0)),5),((c61,(.cut 0)),6),((c62,(.cut 0)),7),((c63,(.cut 0)),8)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C48To63
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C48To63.rejects
