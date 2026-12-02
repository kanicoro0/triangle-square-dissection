import PolygonDissection.ExteriorHeavyParts.S2P0L183Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.O0To124
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨65536,2,49152⟩,⟨49184,2,61488⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨10581,1,14079⟩]
def c1 : List Block := [⟨114720,2,12336⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨10581,1,14079⟩]
def c3 : List Block := [⟨70688,1,53040⟩,⟨49160,2,61452⟩,⟨642,1,2499⟩,⟨10581,1,14079⟩]
def c4 : List Block := [⟨65536,2,49152⟩,⟨54312,1,65340⟩,⟨642,1,2499⟩,⟨10581,1,14079⟩]
def c7 : List Block := [⟨65536,2,49152⟩,⟨49184,2,61488⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨10581,1,14079⟩]
def c8 : List Block := [⟨114720,2,12336⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨10581,1,14079⟩]
def c10 : List Block := [⟨70176,1,52656⟩,⟨49160,2,61452⟩,⟨1154,1,2883⟩,⟨10581,1,14079⟩]
def c11 : List Block := [⟨65536,2,49152⟩,⟨53800,1,64956⟩,⟨1154,1,2883⟩,⟨10581,1,14079⟩]
def c120 : List Block := [⟨65536,2,49152⟩,⟨8224,2,12336⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨51541,1,63231⟩]
def c121 : List Block := [⟨73760,2,61488⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨51541,1,63231⟩]
def c123 : List Block := [⟨70688,1,53040⟩,⟨8200,2,12300⟩,⟨642,1,2499⟩,⟨51541,1,63231⟩]
def c124 : List Block := [⟨65536,2,49152⟩,⟨13352,1,16188⟩,⟨642,1,2499⟩,⟨51541,1,63231⟩]
def covers := [c0,c1,c3,c4,c7,c8,c10,c11,c120,c121,c123,c124]
private def nodes : Array Node := #[.palette #[0,1,2,3,0,4,5,6,7,8,6,7,8,9,10,10,11],.palette #[0,1,0,2,0,3,4,1,0,2,1,0,2,5,6,6,7],.palette #[0,1,2,3,0,4,5,6,7,8,6,7,8,0,4,4,9],.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,1],0⟩,.palette #[0,1,2,3,0,4,5,6,7,8,6,7,8,9,10,10,10],.palette #[0,1,0,2,0,3,4,1,0,2,1,0,2,5,6,6,6],.palette #[0,1,2,3,0,4,5,6,7,8,6,7,8,0,4,4,4],.dual ⟨#[-1,-1,0,1,-1,1,1,0],0⟩,.palette #[0,1,0,2,0,3,4,1,0,1,3,0,3,0,2,2,5],.dual ⟨#[-1,0,0,1,-1,0,1,0],0⟩,.palette #[0,1,0,2,0,3,4,1,0,3,1,0,3,0,2,2,5],.dual ⟨#[0,0,0,0,-1,0,1,1],4096⟩]
private def rows : List (Job × Nat) := [((c7,(.cut 1)),0),((c7,(.cut 3)),1),((c7,(.cut 5)),2),((c7,.anchor),3),((c7,.half),4),((c8,(.cut 1)),5),((c8,(.cut 3)),6),((c8,(.cut 5)),7),((c8,.anchor),3),((c8,.half),4),((c0,(.cut 0)),8),((c1,(.cut 0)),8),((c3,(.cut 0)),9),((c4,(.cut 0)),10),((c10,(.cut 0)),11),((c11,(.cut 0)),12),((c120,(.cut 0)),8),((c121,(.cut 0)),8),((c123,(.cut 0)),10),((c124,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.O0To124
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.O0To124.rejects
