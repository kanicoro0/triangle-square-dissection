import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C16To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨16384,2,40960⟩,⟨10272,1,7728⟩,⟨5578,1,49039⟩,⟨533,1,447⟩]
def c17 : List Block := [⟨16384,2,40960⟩,⟨10248,1,7692⟩,⟨5602,1,49075⟩,⟨533,1,447⟩]
def c18 : List Block := [⟨16384,2,40960⟩,⟨9512,1,7164⟩,⟨6338,1,47683⟩,⟨533,1,447⟩]
def c19 : List Block := [⟨4160,2,52224⟩,⟨18592,1,46704⟩,⟨9482,1,31695⟩,⟨533,1,447⟩]
def c20 : List Block := [⟨2240,1,54848⟩,⟨20512,2,44080⟩,⟨9482,1,31695⟩,⟨533,1,447⟩]
def c21 : List Block := [⟨4160,2,52224⟩,⟨18568,1,46668⟩,⟨9506,1,31731⟩,⟨533,1,447⟩]
def c22 : List Block := [⟨2240,1,54848⟩,⟨20488,2,44044⟩,⟨9506,1,31731⟩,⟨533,1,447⟩]
def c23 : List Block := [⟨17888,1,29616⟩,⟨4104,2,3084⟩,⟨10242,1,32259⟩,⟨533,1,447⟩]
def c24 : List Block := [⟨4128,2,3120⟩,⟨17864,1,29580⟩,⟨10242,1,32259⟩,⟨533,1,447⟩]
def c25 : List Block := [⟨16384,2,40960⟩,⟨2208,1,5744⟩,⟨13642,1,47055⟩,⟨533,1,447⟩]
def c26 : List Block := [⟨16384,2,40960⟩,⟨2184,1,5708⟩,⟨13666,1,47091⟩,⟨533,1,447⟩]
def c27 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨17802,1,54159⟩,⟨533,1,447⟩]
def c28 : List Block := [⟨4160,2,52224⟩,⟨10272,1,7728⟩,⟨17802,1,54159⟩,⟨533,1,447⟩]
def c29 : List Block := [⟨10304,1,56832⟩,⟨4104,2,3084⟩,⟨17826,1,54195⟩,⟨533,1,447⟩]
def c30 : List Block := [⟨4160,2,52224⟩,⟨10248,1,7692⟩,⟨17826,1,54195⟩,⟨533,1,447⟩]
def c31 : List Block := [⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨17858,1,4995⟩,⟨533,1,447⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[0,1,0,1,0,2,3,3,1,4,1,3,5,1,5],.palette #[0,1,0,1,0,2,3,4,1,0,1,4,5,1,6],.palette #[0,1,0,1,0,2,3,4,5,6,5,4,7,5,8],.dual ⟨#[-1,1,0,1,-1,1,-1,-1],395⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.palette #[0,1,0,2,0,1,3,3,1,4,1,3,5,1,5],.palette #[0,1,0,2,0,1,3,4,1,0,1,4,5,1,6],.palette #[0,1,0,2,0,1,3,4,5,6,5,4,7,5,8],.dual ⟨#[-1,0,1,1,-1,1,-1,-1],403⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,1,0,2,1,1,1,0,1,3,1,3,4],.palette #[0,1,0,2,0,1,1,1,1,0,1,3,1,3,4],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[0,1,0,1,0,2,3,4,1,0,1,4,3,1,4],.palette #[0,1,0,2,0,1,3,4,1,0,1,4,3,1,4],.palette #[0,1,0,1,0,2,1,3,1,0,1,3,1,1,4],.palette #[0,1,0,2,0,1,1,3,1,0,1,3,1,1,4],.dual ⟨#[-1,1,0,1,-1,0,-1,-1],0⟩,.pivot 14 [(⟨9,14,true⟩,17),(⟨12,14,false⟩,17)],.palette #[0,1,0,1,0,2,3,1,1,0,1,4,5,4,1],.dual ⟨#[-1,0,1,1,-1,0,-1,-1],0⟩,.pivot 14 [(⟨9,14,true⟩,20),(⟨12,14,false⟩,20)],.palette #[0,1,0,2,0,1,3,1,1,0,1,4,5,4,1],.palette #[0,1,0,2,0,3,1,1,1,0,1,4,5,4,1]]
private def rows : List (Job × Nat) := [((c20,(.cut 1)),0),((c20,(.cut 3)),1),((c20,(.cut 5)),2),((c20,.anchor),3),((c20,.half),4),((c22,(.cut 1)),5),((c22,(.cut 3)),6),((c22,(.cut 5)),7),((c22,.anchor),8),((c22,.half),9),((c16,(.cut 0)),10),((c17,(.cut 0)),11),((c18,(.cut 0)),12),((c19,(.cut 0)),13),((c21,(.cut 0)),14),((c23,(.cut 0)),12),((c24,(.cut 0)),12),((c25,(.cut 0)),15),((c26,(.cut 0)),16),((c27,(.cut 0)),18),((c28,(.cut 0)),19),((c29,(.cut 0)),21),((c30,(.cut 0)),22),((c31,(.cut 0)),23)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C16To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C16To31.rejects
