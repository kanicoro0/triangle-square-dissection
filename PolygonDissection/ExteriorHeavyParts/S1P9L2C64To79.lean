import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C64To79
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨10272,1,7728⟩,⟨4424,2,52428⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def c65 : List Block := [⟨320,2,49344⟩,⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def c66 : List Block := [⟨4448,2,52464⟩,⟨10248,1,7692⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def c67 : List Block := [⟨4128,2,3120⟩,⟨10568,1,57036⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def c68 : List Block := [⟨320,2,49344⟩,⟨14376,1,4668⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def c69 : List Block := [⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨1474,1,45955⟩,⟨16917,1,41407⟩]
def c70 : List Block := [⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨1474,1,45955⟩,⟨16917,1,41407⟩]
def c71 : List Block := [⟨9280,1,56064⟩,⟨2208,1,5744⟩,⟨4362,2,27855⟩,⟨16917,1,41407⟩]
def c72 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨4362,2,27855⟩,⟨16917,1,41407⟩]
def c73 : List Block := [⟨9280,1,56064⟩,⟨2184,1,5708⟩,⟨4386,2,27891⟩,⟨16917,1,41407⟩]
def c74 : List Block := [⟨1216,1,54080⟩,⟨10248,1,7692⟩,⟨4386,2,27891⟩,⟨16917,1,41407⟩]
def c75 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨5258,1,32591⟩,⟨16917,1,41407⟩]
def c76 : List Block := [⟨320,2,49344⟩,⟨10248,1,7692⟩,⟨5282,1,32627⟩,⟨16917,1,41407⟩]
def c77 : List Block := [⟨4448,2,52464⟩,⟨2184,1,5708⟩,⟨9218,1,31491⟩,⟨16917,1,41407⟩]
def c78 : List Block := [⟨2208,1,5744⟩,⟨4424,2,52428⟩,⟨9218,1,31491⟩,⟨16917,1,41407⟩]
def c79 : List Block := [⟨1216,1,54080⟩,⟨4128,2,3120⟩,⟨10506,1,32463⟩,⟨16917,1,41407⟩]
def covers := [c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79]
private def nodes : Array Node := #[.palette #[0,1,0,1,0,2,3,3,1,4,3,1,5,1,4],.palette #[0,1,0,1,0,2,3,4,1,0,4,1,5,1,6],.palette #[0,1,0,1,0,2,3,4,5,6,4,5,7,5,0],.palette #[0,1,2,1,0,3,4,4,1,2,4,1,5,1,2],.dual ⟨#[0,0,0,0,0,0,0,0],2⟩,.pivot 0 [(⟨0,3,true⟩,3),(⟨0,7,true⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.palette #[0,1,0,2,0,3,2,1,2,0,1,4,5,4,0],.palette #[0,1,0,2,0,3,4,1,4,0,1,5,6,5,0],.palette #[0,1,0,2,0,3,3,1,3,0,1,4,5,4,0],.dual ⟨#[-1,-1,0,1,-1,0,1,-1],0⟩,.palette #[0,1,0,2,0,2,3,1,3,0,1,4,4,4,0],.palette #[0,1,0,2,0,3,1,1,1,0,1,4,5,4,0],.palette #[0,1,0,1,0,2,3,4,1,0,3,4,1,3,0],.palette #[0,1,0,1,0,2,3,3,1,0,3,4,5,4,0],.palette #[0,1,0,2,0,1,3,4,1,0,3,4,1,3,0],.palette #[0,1,0,2,0,1,3,3,1,0,3,4,5,4,0],.palette #[0,1,0,1,0,2,3,1,3,0,1,4,1,4,0],.palette #[0,1,0,2,0,1,3,1,3,0,1,4,1,4,0],.palette #[0,1,0,2,0,3,3,4,3,0,1,4,3,1,0],.palette #[0,1,0,2,0,3,2,4,2,0,1,4,2,1,0]]
private def rows : List (Job × Nat) := [((c79,(.cut 1)),0),((c79,(.cut 3)),1),((c79,(.cut 5)),2),((c79,.anchor),5),((c79,.half),6),((c64,(.cut 0)),7),((c65,(.cut 0)),8),((c66,(.cut 0)),9),((c67,(.cut 0)),10),((c68,(.cut 0)),11),((c69,(.cut 0)),12),((c70,(.cut 0)),12),((c71,(.cut 0)),13),((c72,(.cut 0)),14),((c73,(.cut 0)),15),((c74,(.cut 0)),16),((c75,(.cut 0)),17),((c76,(.cut 0)),18),((c77,(.cut 0)),19),((c78,(.cut 0)),20)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C64To79
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C64To79.rejects
