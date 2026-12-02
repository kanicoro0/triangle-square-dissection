import PolygonDissection.ExteriorHeavyParts.S1P13L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C8To15
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c8 : List Block := [⟨32768,2,24576⟩,⟨2592,1,1968⟩,⟨90250,1,26703⟩,⟨5461,1,4095⟩]
def c9 : List Block := [⟨32768,2,24576⟩,⟨2568,1,1932⟩,⟨90274,1,26739⟩,⟨5461,1,4095⟩]
def c10 : List Block := [⟨16416,2,49200⟩,⟨2568,1,1932⟩,⟨106626,1,51267⟩,⟨5461,1,4095⟩]
def c11 : List Block := [⟨2592,1,1968⟩,⟨16392,2,49164⟩,⟨106626,1,51267⟩,⟨5461,1,4095⟩]
def c12 : List Block := [⟨75808,1,48688⟩,⟨33416,1,29132⟩,⟨4098,2,3075⟩,⟨17749,1,50175⟩]
def c13 : List Block := [⟨66208,1,45552⟩,⟨43016,1,32268⟩,⟨4098,2,3075⟩,⟨17749,1,50175⟩]
def c14 : List Block := [⟨43040,1,32304⟩,⟨66184,1,45516⟩,⟨4098,2,3075⟩,⟨17749,1,50175⟩]
def c15 : List Block := [⟨33440,1,29168⟩,⟨75784,1,48652⟩,⟨4098,2,3075⟩,⟨17749,1,50175⟩]
def covers := [c8,c9,c10,c11,c12,c13,c14,c15]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,-1,-1],0⟩,.dual ⟨#[-1,-1,0,1,1,1,0,0],0⟩,.dual ⟨#[-1,0,-1,1,1,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,1,0,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c8,(.cut 0)),0),((c9,(.cut 0)),0),((c10,(.cut 0)),1),((c11,(.cut 0)),2),((c12,(.cut 0)),3),((c13,(.cut 0)),3),((c14,(.cut 0)),3),((c15,(.cut 0)),3)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C8To15
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C8To15.rejects
