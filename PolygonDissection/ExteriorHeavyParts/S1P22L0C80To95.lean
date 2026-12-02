import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C80To95
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c80 : List Block := [⟨704,1,5088⟩,⟨7188,1,45598⟩,⟨258,2,24963⟩,⟨24617,1,49277⟩]
def c81 : List Block := [⟨656,1,5016⟩,⟨7236,1,45670⟩,⟨258,2,24963⟩,⟨24617,1,49277⟩]
def c82 : List Block := [⟨5184,1,7776⟩,⟨2052,2,44038⟩,⟨914,1,29211⟩,⟨24617,1,49277⟩]
def c83 : List Block := [⟨5136,1,7704⟩,⟨2052,2,44038⟩,⟨962,1,29283⟩,⟨24617,1,49277⟩]
def c84 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨260,2,24966⟩,⟨2050,2,44035⟩,⟨24617,1,49277⟩]
def c85 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨2050,2,44035⟩,⟨24617,1,49277⟩]
def c86 : List Block := [⟨5184,1,7776⟩,⟨916,1,29214⟩,⟨2050,2,44035⟩,⟨24617,1,49277⟩]
def c87 : List Block := [⟨5136,1,7704⟩,⟨964,1,29286⟩,⟨2050,2,44035⟩,⟨24617,1,49277⟩]
def c88 : List Block := [⟨704,1,5088⟩,⟨5396,1,32670⟩,⟨2050,2,44035⟩,⟨24617,1,49277⟩]
def c89 : List Block := [⟨656,1,5016⟩,⟨5444,1,32742⟩,⟨2050,2,44035⟩,⟨24617,1,49277⟩]
def c90 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2310,2,52613⟩,⟨24617,1,49277⟩]
def c91 : List Block := [⟨4672,1,7008⟩,⟨1168,1,5784⟩,⟨2310,2,52613⟩,⟨24617,1,49277⟩]
def c92 : List Block := [⟨1216,1,5856⟩,⟨4624,1,6936⟩,⟨2310,2,52613⟩,⟨24617,1,49277⟩]
def c93 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2310,2,52613⟩,⟨24617,1,49277⟩]
def c94 : List Block := [⟨5184,1,7776⟩,⟨260,2,24966⟩,⟨2706,1,49051⟩,⟨24617,1,49277⟩]
def c95 : List Block := [⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨2754,1,49123⟩,⟨24617,1,49277⟩]
def covers := [c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,c90,c91,c92,c93,c94,c95]
private def nodes : Array Node := #[.palette #[0,1,2,0,2,0,3,4,1,4,2,2,2,0,5],.palette #[0,1,2,0,3,0,2,4,1,4,2,2,2,0,5],.palette #[0,1,2,0,1,0,3,1,1,1,4,2,4,0,5],.palette #[0,1,2,0,3,0,1,1,1,1,4,2,4,0,5],.palette #[0,1,2,0,3,4,5,6,2,6,7,1,7,0,8],.palette #[0,1,2,0,2,0,3,2,2,2,4,1,4,0,5],.palette #[0,1,2,0,3,0,2,2,2,2,4,1,4,0,5],.palette #[0,1,2,0,2,0,3,4,2,4,2,1,2,0,5],.palette #[0,1,2,0,3,0,2,4,2,4,2,1,2,0,5],.palette #[0,1,1,0,2,3,4,5,1,5,6,1,6,0,7],.palette #[0,1,1,0,2,3,4,5,1,6,5,1,6,0,7],.palette #[0,1,2,0,1,0,3,1,2,1,4,1,4,0,5],.palette #[0,1,2,0,3,0,1,1,2,1,4,1,4,0,5]]
private def rows : List (Job × Nat) := [((c80,(.cut 0)),0),((c81,(.cut 0)),1),((c82,(.cut 0)),2),((c83,(.cut 0)),3),((c84,(.cut 0)),4),((c85,(.cut 0)),4),((c86,(.cut 0)),5),((c87,(.cut 0)),6),((c88,(.cut 0)),7),((c89,(.cut 0)),8),((c90,(.cut 0)),9),((c91,(.cut 0)),10),((c92,(.cut 0)),10),((c93,(.cut 0)),9),((c94,(.cut 0)),11),((c95,(.cut 0)),12)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C80To95
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C80To95.rejects
