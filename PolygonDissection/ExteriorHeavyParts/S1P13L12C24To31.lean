import PolygonDissection.ExteriorHeavyParts.S1P13L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C24To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c24 : List Block := [⟨106656,1,51312⟩,⟨2568,1,1932⟩,⟨1026,2,771⟩,⟨20821,1,52479⟩]
def c25 : List Block := [⟨2592,1,1968⟩,⟨106632,1,51276⟩,⟨1026,2,771⟩,⟨20821,1,52479⟩]
def c26 : List Block := [⟨106656,1,51312⟩,⟨1032,2,780⟩,⟨2562,1,1923⟩,⟨20821,1,52479⟩]
def c27 : List Block := [⟨1056,2,816⟩,⟨106632,1,51276⟩,⟨2562,1,1923⟩,⟨20821,1,52479⟩]
def c28 : List Block := [⟨2592,1,1968⟩,⟨1032,2,780⟩,⟨106626,1,51267⟩,⟨20821,1,52479⟩]
def c29 : List Block := [⟨1056,2,816⟩,⟨2568,1,1932⟩,⟨106626,1,51267⟩,⟨20821,1,52479⟩]
def c30 : List Block := [⟨75808,1,48688⟩,⟨33416,1,29132⟩,⟨258,2,195⟩,⟨21589,1,53055⟩]
def c31 : List Block := [⟨66208,1,45552⟩,⟨43016,1,32268⟩,⟨258,2,195⟩,⟨21589,1,53055⟩]
def covers := [c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,0,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,0,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,0,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c24,(.cut 0)),0),((c25,(.cut 0)),0),((c26,(.cut 0)),1),((c27,(.cut 0)),2),((c28,(.cut 0)),1),((c29,(.cut 0)),2),((c30,(.cut 0)),3),((c31,(.cut 0)),3)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C24To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C24To31.rejects
