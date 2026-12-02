import PolygonDissection.ExteriorHeavyParts.S1P4L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C80To83
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c80 : List Block := [⟨10272,1,7728⟩,⟨1160,1,45900⟩,⟨258,2,24771⟩,⟨21077,1,52671⟩]
def c81 : List Block := [⟨9248,1,6960⟩,⟨2184,1,46668⟩,⟨258,2,24771⟩,⟨21077,1,52671⟩]
def c82 : List Block := [⟨10272,1,7728⟩,⟨264,2,41164⟩,⟨1154,1,29507⟩,⟨21077,1,52671⟩]
def c83 : List Block := [⟨9248,1,6960⟩,⟨264,2,41164⟩,⟨2178,1,30275⟩,⟨21077,1,52671⟩]
def covers := [c80,c81,c82,c83]
private def nodes : Array Node := #[.palette #[0,1,0,2,3,4,5,2,1,5,6,2,5,6,7],.palette #[0,1,0,2,0,3,4,2,1,0,3,2,0,3,5],.palette #[0,1,0,2,3,4,0,5,6,7,8,5,7,8,9],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,3,2,4,5,1,3,5,6,1,5,6,7],.palette #[0,1,0,2,0,3,4,1,2,0,3,1,0,3,5],.palette #[0,1,2,3,2,4,2,5,6,7,8,5,7,8,9],.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c81,(.cut 1)),0),((c81,(.cut 3)),1),((c81,(.cut 5)),2),((c81,.anchor),3),((c81,.half),4),((c83,(.cut 1)),5),((c83,(.cut 3)),6),((c83,(.cut 5)),7),((c83,.anchor),3),((c83,.half),4),((c80,(.cut 0)),8),((c82,(.cut 0)),9)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C80To83
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C80To83.rejects
