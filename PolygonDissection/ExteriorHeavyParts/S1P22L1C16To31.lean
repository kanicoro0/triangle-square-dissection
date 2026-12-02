import PolygonDissection.ExteriorHeavyParts.S1P22L1Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C16To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨5184,1,7776⟩,⟨916,1,29214⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c17 : List Block := [⟨5136,1,7704⟩,⟨964,1,29286⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c18 : List Block := [⟨704,1,5088⟩,⟨5396,1,32670⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c19 : List Block := [⟨656,1,5016⟩,⟨5444,1,32742⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c20 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8454,2,41349⟩,⟨18473,1,44157⟩]
def c21 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8454,2,41349⟩,⟨18473,1,44157⟩]
def c22 : List Block := [⟨5184,1,7776⟩,⟨260,2,24966⟩,⟨8850,1,54171⟩,⟨18473,1,44157⟩]
def c23 : List Block := [⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨8898,1,54243⟩,⟨18473,1,44157⟩]
def c24 : List Block := [⟨704,1,5088⟩,⟨260,2,24966⟩,⟨13330,1,56859⟩,⟨18473,1,44157⟩]
def c25 : List Block := [⟨656,1,5016⟩,⟨260,2,24966⟩,⟨13378,1,56931⟩,⟨18473,1,44157⟩]
def c26 : List Block := [⟨8256,2,49248⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨18731,1,52734⟩]
def c27 : List Block := [⟨5184,1,7776⟩,⟨8208,2,49176⟩,⟨644,1,4998⟩,⟨18731,1,52734⟩]
def c28 : List Block := [⟨8256,2,49248⟩,⟨4624,1,6936⟩,⟨1156,1,5766⟩,⟨18731,1,52734⟩]
def c29 : List Block := [⟨4672,1,7008⟩,⟨8208,2,49176⟩,⟨1156,1,5766⟩,⟨18731,1,52734⟩]
def c30 : List Block := [⟨8256,2,49248⟩,⟨1168,1,5784⟩,⟨4612,1,6918⟩,⟨18731,1,52734⟩]
def c31 : List Block := [⟨1216,1,5856⟩,⟨8208,2,49176⟩,⟨4612,1,6918⟩,⟨18731,1,52734⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[0,1,2,3,4,0,5,6,7,8,6,7,8,9,7],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[0,0,1,2,3,0,4,5,0,6,5,0,6,4,0],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.palette #[0,1,2,3,4,3,5,6,7,8,6,7,8,9,7],.palette #[0,0,1,0,2,0,3,4,0,5,4,0,5,2,0],.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[0,1,2,0,2,0,3,4,2,4,2,0,2,1,0],.palette #[0,1,2,0,3,0,2,4,2,4,2,0,2,1,0],.palette #[0,1,1,0,2,0,3,4,1,4,3,0,3,1,0],.palette #[0,1,1,0,2,0,3,4,1,4,2,0,2,1,0],.palette #[0,1,2,0,1,0,3,4,2,4,1,0,1,1,0],.palette #[0,1,2,0,3,0,1,4,2,4,1,0,1,1,0]]
private def rows : List (Job × Nat) := [((c28,(.cut 1)),0),((c28,(.cut 3)),1),((c28,(.cut 5)),2),((c28,.anchor),3),((c28,.half),4),((c29,(.cut 1)),5),((c29,(.cut 3)),1),((c29,(.cut 5)),6),((c29,.anchor),3),((c29,.half),7),((c30,(.cut 1)),0),((c30,(.cut 3)),1),((c30,(.cut 5)),2),((c30,.anchor),3),((c30,.half),4),((c31,(.cut 1)),5),((c31,(.cut 3)),1),((c31,(.cut 5)),6),((c31,.anchor),3),((c31,.half),7),((c16,(.cut 0)),8),((c17,(.cut 0)),9),((c18,(.cut 0)),10),((c19,(.cut 0)),11),((c20,(.cut 0)),12),((c21,(.cut 0)),13),((c22,(.cut 0)),8),((c23,(.cut 0)),9),((c24,(.cut 0)),14),((c25,(.cut 0)),15),((c26,(.cut 0)),9),((c27,(.cut 0)),8)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C16To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C16To31.rejects
