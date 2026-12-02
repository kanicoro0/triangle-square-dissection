import PolygonDissection.ExteriorHeavyParts.S1P17L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C64To79
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨320,2,49344⟩,⟨18592,1,46704⟩,⟨8706,1,31107⟩,⟨5149,1,3891⟩]
def c65 : List Block := [⟨16384,2,40960⟩,⟨2208,1,5744⟩,⟨9026,1,47427⟩,⟨5149,1,3891⟩]
def c66 : List Block := [⟨8768,1,55680⟩,⟨18568,1,46668⟩,⟨258,2,24771⟩,⟨5173,1,3855⟩]
def c67 : List Block := [⟨2240,1,54848⟩,⟨25096,1,47500⟩,⟨258,2,24771⟩,⟨5173,1,3855⟩]
def c68 : List Block := [⟨8768,1,55680⟩,⟨16648,2,41164⟩,⟨2178,1,30275⟩,⟨5173,1,3855⟩]
def c69 : List Block := [⟨320,2,49344⟩,⟨25096,1,47500⟩,⟨2178,1,30275⟩,⟨5173,1,3855⟩]
def c70 : List Block := [⟨16384,2,40960⟩,⟨8712,1,6540⟩,⟨2498,1,46723⟩,⟨5173,1,3855⟩]
def c71 : List Block := [⟨2240,1,54848⟩,⟨16648,2,41164⟩,⟨8706,1,31107⟩,⟨5173,1,3855⟩]
def c72 : List Block := [⟨320,2,49344⟩,⟨18568,1,46668⟩,⟨8706,1,31107⟩,⟨5173,1,3855⟩]
def c73 : List Block := [⟨16384,2,40960⟩,⟨2184,1,5708⟩,⟨9026,1,47427⟩,⟨5173,1,3855⟩]
def c74 : List Block := [⟨26656,1,48688⟩,⟨264,2,204⟩,⟨642,1,29123⟩,⟨5205,1,53055⟩]
def c75 : List Block := [⟨288,2,240⟩,⟨26632,1,48652⟩,⟨642,1,29123⟩,⟨5205,1,53055⟩]
def c76 : List Block := [⟨17056,1,45552⟩,⟨264,2,204⟩,⟨10242,1,32259⟩,⟨5205,1,53055⟩]
def c77 : List Block := [⟨288,2,240⟩,⟨17032,1,45516⟩,⟨10242,1,32259⟩,⟨5205,1,53055⟩]
def c78 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨264,2,204⟩,⟨642,1,29123⟩,⟨17429,1,41791⟩]
def c79 : List Block := [⟨14432,1,53808⟩,⟨264,2,204⟩,⟨642,1,29123⟩,⟨17429,1,41791⟩]
def covers := [c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,0,3,1,4,3,5,6,5,3,4],.palette #[0,1,0,2,0,0,3,4,5,6,0,1,0,6,7],.palette #[0,1,0,2,0,0,3,4,5,6,7,8,7,6,9],.palette #[0,1,0,2,0,3,4,1,5,4,0,1,0,4,5],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,2,3,2,4,5,1,6,1,7,5,5,5,7],.palette #[0,1,0,2,0,3,4,1,5,1,0,3,3,3,6],.palette #[0,1,0,2,0,3,3,4,5,4,6,7,7,7,0],.palette #[0,1,0,2,0,3,3,1,4,1,0,3,5,3,0],.palette #[0,1,0,0,0,2,3,4,3,1,0,2,0,1,4],.palette #[0,1,0,0,0,2,1,3,1,1,0,2,0,1,4],.palette #[0,1,0,2,0,0,3,4,1,3,0,2,0,3,4],.palette #[0,1,0,2,0,0,3,3,1,2,0,4,0,2,2],.dual ⟨#[-1,-1,0,-1,1,1,1,-1],0⟩,.palette #[0,1,0,2,0,0,3,3,4,1,0,5,0,1,4],.palette #[0,1,0,2,0,0,3,4,3,1,0,2,0,1,4],.palette #[0,1,0,2,0,0,1,3,1,1,0,2,0,1,4],.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩,.dual ⟨#[-1,0,0,0,1,0,-1,-1],0⟩]
private def rows : List (Job × Nat) := [((c68,(.cut 1)),0),((c68,(.cut 3)),1),((c68,(.cut 5)),2),((c68,.anchor),3),((c68,.half),4),((c79,(.cut 1)),5),((c79,(.cut 3)),6),((c79,(.cut 5)),7),((c79,.anchor),8),((c79,.half),4),((c64,(.cut 0)),9),((c65,(.cut 0)),10),((c66,(.cut 0)),11),((c67,(.cut 0)),12),((c69,(.cut 0)),13),((c70,(.cut 0)),13),((c71,(.cut 0)),14),((c72,(.cut 0)),15),((c73,(.cut 0)),16),((c74,(.cut 0)),17),((c75,(.cut 0)),18),((c76,(.cut 0)),17),((c77,(.cut 0)),18),((c78,(.cut 0)),19)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C64To79
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C64To79.rejects
