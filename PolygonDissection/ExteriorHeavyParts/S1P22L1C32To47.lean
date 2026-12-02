import PolygonDissection.ExteriorHeavyParts.S1P22L1Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C32To47
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨8256,2,49248⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨18731,1,52734⟩]
def c33 : List Block := [⟨704,1,5088⟩,⟨8208,2,49176⟩,⟨5124,1,7686⟩,⟨18731,1,52734⟩]
def c34 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c35 : List Block := [⟨4672,1,7008⟩,⟨1168,1,5784⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c36 : List Block := [⟨1216,1,5856⟩,⟨4624,1,6936⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c37 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c38 : List Block := [⟨8256,2,49248⟩,⟨5136,1,7704⟩,⟨642,1,4995⟩,⟨18733,1,52731⟩]
def c39 : List Block := [⟨5184,1,7776⟩,⟨8208,2,49176⟩,⟨642,1,4995⟩,⟨18733,1,52731⟩]
def c40 : List Block := [⟨8256,2,49248⟩,⟨4624,1,6936⟩,⟨1154,1,5763⟩,⟨18733,1,52731⟩]
def c41 : List Block := [⟨4672,1,7008⟩,⟨8208,2,49176⟩,⟨1154,1,5763⟩,⟨18733,1,52731⟩]
def c42 : List Block := [⟨8256,2,49248⟩,⟨1168,1,5784⟩,⟨4610,1,6915⟩,⟨18733,1,52731⟩]
def c43 : List Block := [⟨1216,1,5856⟩,⟨8208,2,49176⟩,⟨4610,1,6915⟩,⟨18733,1,52731⟩]
def c44 : List Block := [⟨8256,2,49248⟩,⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨18733,1,52731⟩]
def c45 : List Block := [⟨704,1,5088⟩,⟨8208,2,49176⟩,⟨5122,1,7683⟩,⟨18733,1,52731⟩]
def c46 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c47 : List Block := [⟨4672,1,7008⟩,⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47]
private def nodes : Array Node := #[.palette #[0,1,2,3,4,0,5,6,7,8,6,7,8,9,7],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,0,2,0,3,4,0,5,4,0,5,3,0],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],1⟩,.palette #[0,1,2,3,4,3,5,6,7,8,6,7,8,9,7],.palette #[0,1,2,2,3,2,4,5,2,6,5,2,6,3,2],.dual ⟨#[1,-1,0,0,-1,0,1,-1],1⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c40,(.cut 1)),0),((c40,(.cut 3)),1),((c40,(.cut 5)),2),((c40,.anchor),3),((c40,.half),4),((c41,(.cut 1)),5),((c41,(.cut 3)),1),((c41,(.cut 5)),6),((c41,.anchor),3),((c41,.half),7),((c42,(.cut 1)),0),((c42,(.cut 3)),1),((c42,(.cut 5)),2),((c42,.anchor),3),((c42,.half),4),((c43,(.cut 1)),5),((c43,(.cut 3)),1),((c43,(.cut 5)),6),((c43,.anchor),3),((c43,.half),7),((c32,(.cut 0)),8),((c33,(.cut 0)),9),((c34,(.cut 0)),10),((c35,(.cut 0)),10),((c36,(.cut 0)),10),((c37,(.cut 0)),10),((c38,(.cut 0)),11),((c39,(.cut 0)),12),((c44,(.cut 0)),8),((c45,(.cut 0)),9),((c46,(.cut 0)),10),((c47,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C32To47
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C32To47.rejects
