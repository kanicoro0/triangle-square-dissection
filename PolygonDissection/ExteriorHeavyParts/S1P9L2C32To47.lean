import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C32To47
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨17858,1,4995⟩,⟨533,1,447⟩]
def c33 : List Block := [⟨2240,1,54848⟩,⟨16672,2,41200⟩,⟨9224,1,6924⟩,⟨4631,1,28092⟩]
def c34 : List Block := [⟨320,2,49344⟩,⟨18592,1,46704⟩,⟨9224,1,6924⟩,⟨4631,1,28092⟩]
def c35 : List Block := [⟨1216,1,54080⟩,⟨16672,2,41200⟩,⟨10248,1,7692⟩,⟨4631,1,28092⟩]
def c36 : List Block := [⟨320,2,49344⟩,⟨17568,1,45936⟩,⟨10248,1,7692⟩,⟨4631,1,28092⟩]
def c37 : List Block := [⟨2240,1,54848⟩,⟨9248,1,6960⟩,⟨16648,2,41164⟩,⟨4631,1,28092⟩]
def c38 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨16648,2,41164⟩,⟨4631,1,28092⟩]
def c39 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨17544,1,45900⟩,⟨4631,1,28092⟩]
def c40 : List Block := [⟨320,2,49344⟩,⟨9248,1,6960⟩,⟨18568,1,46668⟩,⟨4631,1,28092⟩]
def c41 : List Block := [⟨16384,2,40960⟩,⟨10272,1,7728⟩,⟨1474,1,45955⟩,⟨4637,1,3507⟩]
def c42 : List Block := [⟨16384,2,40960⟩,⟨9248,1,6960⟩,⟨2498,1,46723⟩,⟨4637,1,3507⟩]
def c43 : List Block := [⟨16384,2,40960⟩,⟨10248,1,7692⟩,⟨1474,1,45955⟩,⟨4661,1,3471⟩]
def c44 : List Block := [⟨16384,2,40960⟩,⟨9224,1,6924⟩,⟨2498,1,46723⟩,⟨4661,1,3471⟩]
def c45 : List Block := [⟨18592,1,46704⟩,⟨9224,1,6924⟩,⟨258,2,24771⟩,⟨4693,1,52671⟩]
def c46 : List Block := [⟨17568,1,45936⟩,⟨10248,1,7692⟩,⟨258,2,24771⟩,⟨4693,1,52671⟩]
def c47 : List Block := [⟨10272,1,7728⟩,⟨17544,1,45900⟩,⟨258,2,24771⟩,⟨4693,1,52671⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,3,4,0,5,3,0,5,4],.palette #[0,0,0,1,0,2,3,4,2,0,1,4,0,1,5],.palette #[0,0,0,1,0,2,3,4,5,6,7,4,6,7,2],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1],0⟩,.palette #[0,0,0,1,0,2,3,3,4,0,3,5,6,5,4],.palette #[0,0,0,1,0,2,3,4,2,0,4,1,0,1,5],.palette #[0,0,0,1,0,2,3,4,5,6,4,7,8,7,2],.palette #[0,0,0,1,0,2,3,4,1,0,2,4,0,2,5],.palette #[0,0,0,1,0,2,3,4,5,6,7,4,6,7,1],.palette #[0,0,0,1,0,2,3,4,1,0,4,2,0,2,5],.palette #[0,0,0,1,0,2,3,4,5,6,4,7,8,7,1],.palette #[0,1,0,2,3,4,5,6,1,5,7,6,5,7,6],.palette #[0,1,0,2,0,3,4,3,1,0,2,3,0,2,5],.palette #[0,1,0,2,0,3,0,4,5,6,7,4,6,7,3],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,0,2,0,3,1,1,1,0,1,4,5,4,1],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c33,(.cut 1)),0),((c33,(.cut 3)),1),((c33,(.cut 5)),2),((c33,.anchor),3),((c33,.half),4),((c35,(.cut 1)),5),((c35,(.cut 3)),6),((c35,(.cut 5)),7),((c35,.anchor),3),((c35,.half),4),((c37,(.cut 1)),0),((c37,(.cut 3)),8),((c37,(.cut 5)),9),((c37,.anchor),3),((c37,.half),4),((c38,(.cut 1)),5),((c38,(.cut 3)),10),((c38,(.cut 5)),11),((c38,.anchor),3),((c38,.half),4),((c45,(.cut 1)),12),((c45,(.cut 3)),13),((c45,(.cut 5)),14),((c45,.anchor),15),((c45,.half),16),((c32,(.cut 0)),17),((c34,(.cut 0)),4),((c36,(.cut 0)),4),((c39,(.cut 0)),4),((c40,(.cut 0)),4),((c41,(.cut 0)),18),((c42,(.cut 0)),18),((c43,(.cut 0)),19),((c44,(.cut 0)),19),((c46,(.cut 0)),20),((c47,(.cut 0)),20)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C32To47
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C32To47.rejects
