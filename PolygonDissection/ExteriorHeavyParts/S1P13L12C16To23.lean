import PolygonDissection.ExteriorHeavyParts.S1P13L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C16To23
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨75808,1,48688⟩,⟨4104,2,3084⟩,⟨33410,1,29123⟩,⟨17749,1,50175⟩]
def c17 : List Block := [⟨4128,2,3120⟩,⟨75784,1,48652⟩,⟨33410,1,29123⟩,⟨17749,1,50175⟩]
def c18 : List Block := [⟨66208,1,45552⟩,⟨4104,2,3084⟩,⟨43010,1,32259⟩,⟨17749,1,50175⟩]
def c19 : List Block := [⟨4128,2,3120⟩,⟨66184,1,45516⟩,⟨43010,1,32259⟩,⟨17749,1,50175⟩]
def c20 : List Block := [⟨43040,1,32304⟩,⟨4104,2,3084⟩,⟨66178,1,45507⟩,⟨17749,1,50175⟩]
def c21 : List Block := [⟨4128,2,3120⟩,⟨43016,1,32268⟩,⟨66178,1,45507⟩,⟨17749,1,50175⟩]
def c22 : List Block := [⟨33440,1,29168⟩,⟨4104,2,3084⟩,⟨75778,1,48643⟩,⟨17749,1,50175⟩]
def c23 : List Block := [⟨4128,2,3120⟩,⟨33416,1,29132⟩,⟨75778,1,48643⟩,⟨17749,1,50175⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23]
private def nodes : Array Node := #[.dual ⟨#[-1,0,-1,1,1,0,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,1,0,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c16,(.cut 0)),0),((c17,(.cut 0)),1),((c18,(.cut 0)),0),((c19,(.cut 0)),1),((c20,(.cut 0)),0),((c21,(.cut 0)),1),((c22,(.cut 0)),0),((c23,(.cut 0)),1)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C16To23
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C16To23.rejects
