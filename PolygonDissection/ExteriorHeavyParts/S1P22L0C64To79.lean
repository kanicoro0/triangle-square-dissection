import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C64To79
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨8256,2,49248⟩,⟨5136,1,7704⟩,⟨642,1,4995⟩,⟨18733,1,52731⟩]
def c65 : List Block := [⟨5184,1,7776⟩,⟨8208,2,49176⟩,⟨642,1,4995⟩,⟨18733,1,52731⟩]
def c66 : List Block := [⟨8256,2,49248⟩,⟨4624,1,6936⟩,⟨1154,1,5763⟩,⟨18733,1,52731⟩]
def c67 : List Block := [⟨4672,1,7008⟩,⟨8208,2,49176⟩,⟨1154,1,5763⟩,⟨18733,1,52731⟩]
def c68 : List Block := [⟨8256,2,49248⟩,⟨1168,1,5784⟩,⟨4610,1,6915⟩,⟨18733,1,52731⟩]
def c69 : List Block := [⟨1216,1,5856⟩,⟨8208,2,49176⟩,⟨4610,1,6915⟩,⟨18733,1,52731⟩]
def c70 : List Block := [⟨8256,2,49248⟩,⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨18733,1,52731⟩]
def c71 : List Block := [⟨704,1,5088⟩,⟨8208,2,49176⟩,⟨5122,1,7683⟩,⟨18733,1,52731⟩]
def c72 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c73 : List Block := [⟨4672,1,7008⟩,⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c74 : List Block := [⟨1216,1,5856⟩,⟨4624,1,6936⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c75 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c76 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2052,2,44038⟩,⟨258,2,24963⟩,⟨24617,1,49277⟩]
def c77 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2052,2,44038⟩,⟨258,2,24963⟩,⟨24617,1,49277⟩]
def c78 : List Block := [⟨5184,1,7776⟩,⟨2708,1,49054⟩,⟨258,2,24963⟩,⟨24617,1,49277⟩]
def c79 : List Block := [⟨5136,1,7704⟩,⟨2756,1,49126⟩,⟨258,2,24963⟩,⟨24617,1,49277⟩]
def covers := [c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79]
private def nodes : Array Node := #[.palette #[0,1,2,3,4,0,5,6,7,8,6,7,8,9,10],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,0,2,0,3,4,0,5,4,0,5,3,6],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],1⟩,.palette #[0,1,2,3,4,3,5,6,7,8,6,7,8,9,10],.palette #[0,1,2,2,3,2,4,5,2,6,5,2,6,3,7],.dual ⟨#[1,-1,0,0,-1,0,1,-1],1⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.palette #[0,1,2,0,3,4,5,6,1,6,7,2,7,0,8],.palette #[0,1,2,0,2,0,3,2,1,2,4,2,4,0,5],.palette #[0,1,2,0,3,0,2,2,1,2,4,2,4,0,5]]
private def rows : List (Job × Nat) := [((c66,(.cut 1)),0),((c66,(.cut 3)),1),((c66,(.cut 5)),2),((c66,.anchor),3),((c66,.half),4),((c67,(.cut 1)),5),((c67,(.cut 3)),1),((c67,(.cut 5)),6),((c67,.anchor),3),((c67,.half),7),((c68,(.cut 1)),0),((c68,(.cut 3)),1),((c68,(.cut 5)),2),((c68,.anchor),3),((c68,.half),4),((c69,(.cut 1)),5),((c69,(.cut 3)),1),((c69,(.cut 5)),6),((c69,.anchor),3),((c69,.half),7),((c64,(.cut 0)),8),((c65,(.cut 0)),9),((c70,(.cut 0)),10),((c71,(.cut 0)),11),((c72,(.cut 0)),12),((c73,(.cut 0)),12),((c74,(.cut 0)),12),((c75,(.cut 0)),12),((c76,(.cut 0)),13),((c77,(.cut 0)),13),((c78,(.cut 0)),14),((c79,(.cut 0)),15)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C64To79
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C64To79.rejects
