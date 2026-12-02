import PolygonDissection.ExteriorHeavyParts.S1P13L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C32To39
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨43040,1,32304⟩,⟨66184,1,45516⟩,⟨258,2,195⟩,⟨21589,1,53055⟩]
def c33 : List Block := [⟨33440,1,29168⟩,⟨75784,1,48652⟩,⟨258,2,195⟩,⟨21589,1,53055⟩]
def c34 : List Block := [⟨75808,1,48688⟩,⟨264,2,204⟩,⟨33410,1,29123⟩,⟨21589,1,53055⟩]
def c35 : List Block := [⟨288,2,240⟩,⟨75784,1,48652⟩,⟨33410,1,29123⟩,⟨21589,1,53055⟩]
def c36 : List Block := [⟨66208,1,45552⟩,⟨264,2,204⟩,⟨43010,1,32259⟩,⟨21589,1,53055⟩]
def c37 : List Block := [⟨288,2,240⟩,⟨66184,1,45516⟩,⟨43010,1,32259⟩,⟨21589,1,53055⟩]
def c38 : List Block := [⟨43040,1,32304⟩,⟨264,2,204⟩,⟨66178,1,45507⟩,⟨21589,1,53055⟩]
def c39 : List Block := [⟨288,2,240⟩,⟨43016,1,32268⟩,⟨66178,1,45507⟩,⟨21589,1,53055⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c32,(.cut 0)),0),((c33,(.cut 0)),0),((c34,(.cut 0)),1),((c35,(.cut 0)),2),((c36,(.cut 0)),1),((c37,(.cut 0)),2),((c38,(.cut 0)),1),((c39,(.cut 0)),2)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C32To39
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C32To39.rejects
