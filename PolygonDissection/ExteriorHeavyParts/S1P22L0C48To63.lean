import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C48To63
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c48 : List Block := [⟨5184,1,7776⟩,⟨260,2,24966⟩,⟨8850,1,54171⟩,⟨18473,1,44157⟩]
def c49 : List Block := [⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨8898,1,54243⟩,⟨18473,1,44157⟩]
def c50 : List Block := [⟨704,1,5088⟩,⟨260,2,24966⟩,⟨13330,1,56859⟩,⟨18473,1,44157⟩]
def c51 : List Block := [⟨656,1,5016⟩,⟨260,2,24966⟩,⟨13378,1,56931⟩,⟨18473,1,44157⟩]
def c52 : List Block := [⟨8256,2,49248⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨18731,1,52734⟩]
def c53 : List Block := [⟨5184,1,7776⟩,⟨8208,2,49176⟩,⟨644,1,4998⟩,⟨18731,1,52734⟩]
def c54 : List Block := [⟨8256,2,49248⟩,⟨4624,1,6936⟩,⟨1156,1,5766⟩,⟨18731,1,52734⟩]
def c55 : List Block := [⟨4672,1,7008⟩,⟨8208,2,49176⟩,⟨1156,1,5766⟩,⟨18731,1,52734⟩]
def c56 : List Block := [⟨8256,2,49248⟩,⟨1168,1,5784⟩,⟨4612,1,6918⟩,⟨18731,1,52734⟩]
def c57 : List Block := [⟨1216,1,5856⟩,⟨8208,2,49176⟩,⟨4612,1,6918⟩,⟨18731,1,52734⟩]
def c58 : List Block := [⟨8256,2,49248⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨18731,1,52734⟩]
def c59 : List Block := [⟨704,1,5088⟩,⟨8208,2,49176⟩,⟨5124,1,7686⟩,⟨18731,1,52734⟩]
def c60 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c61 : List Block := [⟨4672,1,7008⟩,⟨1168,1,5784⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c62 : List Block := [⟨1216,1,5856⟩,⟨4624,1,6936⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def c63 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨18731,1,52734⟩]
def covers := [c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63]
private def nodes : Array Node := #[.palette #[0,1,2,3,4,0,5,6,7,8,6,7,8,9,10],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[0,0,1,2,3,0,4,5,0,6,5,0,6,4,7],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.palette #[0,1,2,3,4,3,5,6,7,8,6,7,8,9,10],.palette #[0,0,1,0,2,0,3,4,0,5,4,0,5,2,6],.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[0,1,2,0,1,0,3,4,2,4,1,0,1,1,5],.palette #[0,1,2,0,3,0,1,4,2,4,1,0,1,1,5],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c54,(.cut 1)),0),((c54,(.cut 3)),1),((c54,(.cut 5)),2),((c54,.anchor),3),((c54,.half),4),((c55,(.cut 1)),5),((c55,(.cut 3)),1),((c55,(.cut 5)),6),((c55,.anchor),3),((c55,.half),7),((c56,(.cut 1)),0),((c56,(.cut 3)),1),((c56,(.cut 5)),2),((c56,.anchor),3),((c56,.half),4),((c57,(.cut 1)),5),((c57,(.cut 3)),1),((c57,(.cut 5)),6),((c57,.anchor),3),((c57,.half),7),((c48,(.cut 0)),8),((c49,(.cut 0)),9),((c50,(.cut 0)),10),((c51,(.cut 0)),11),((c52,(.cut 0)),9),((c53,(.cut 0)),8),((c58,(.cut 0)),12),((c59,(.cut 0)),13),((c60,(.cut 0)),14),((c61,(.cut 0)),14),((c62,(.cut 0)),14),((c63,(.cut 0)),14)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C48To63
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C48To63.rejects
