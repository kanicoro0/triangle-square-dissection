import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.L168To191
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c168 : List Block := [⟨8256,2,49248⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨18731,1,52734⟩]
def c169 : List Block := [⟨704,1,5088⟩,⟨8208,2,49176⟩,⟨5124,1,7686⟩,⟨18731,1,52734⟩]
def c190 : List Block := [⟨704,1,5088⟩,⟨272,2,408⟩,⟨5124,1,7686⟩,⟨26667,1,3198⟩]
def c191 : List Block := [⟨320,2,480⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨26667,1,3198⟩]
def covers := [c168,c169,c190,c191]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.palette #[0,0,1,0,2,0,3,4,5,4,1,0,1,0,0]]
private def rows : List (Job × Nat) := [((c168,(.cut 0)),0),((c169,(.cut 0)),1),((c190,(.cut 0)),2),((c191,(.cut 0)),2)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.L168To191
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.L168To191.rejects
