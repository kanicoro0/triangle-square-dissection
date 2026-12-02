import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C80To95
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c80 : List Block := [⟨1216,1,54080⟩,⟨4104,2,3084⟩,⟨10530,1,32499⟩,⟨16917,1,41407⟩]
def c81 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨1160,1,4940⟩,⟨17175,1,49532⟩]
def c82 : List Block := [⟨4160,2,52224⟩,⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨17175,1,49532⟩]
def c83 : List Block := [⟨10304,1,56832⟩,⟨1184,1,4976⟩,⟨4104,2,3084⟩,⟨17175,1,49532⟩]
def c84 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨17175,1,49532⟩]
def c85 : List Block := [⟨4160,2,52224⟩,⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨17175,1,49532⟩]
def c86 : List Block := [⟨1216,1,54080⟩,⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨17175,1,49532⟩]
def c87 : List Block := [⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨1154,1,29507⟩,⟨17237,1,24959⟩]
def c88 : List Block := [⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨1154,1,29507⟩,⟨17237,1,24959⟩]
def c89 : List Block := [⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨4098,2,27651⟩,⟨17237,1,24959⟩]
def c90 : List Block := [⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨4098,2,27651⟩,⟨17237,1,24959⟩]
def c91 : List Block := [⟨4128,2,3120⟩,⟨1160,1,4940⟩,⟨10242,1,32259⟩,⟨17237,1,24959⟩]
def c92 : List Block := [⟨1184,1,4976⟩,⟨4104,2,3084⟩,⟨10242,1,32259⟩,⟨17237,1,24959⟩]
def c93 : List Block := [⟨2240,1,54848⟩,⟨9248,1,6960⟩,⟨258,2,24771⟩,⟨21021,1,44467⟩]
def c94 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨258,2,24771⟩,⟨21021,1,44467⟩]
def c95 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨1154,1,29507⟩,⟨21021,1,44467⟩]
def covers := [c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,c90,c91,c92,c93,c94,c95]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,1,3,3,1,4,3,1,5,1,4],.palette #[0,1,0,2,0,1,3,4,1,0,4,1,5,1,6],.palette #[0,1,0,2,0,1,3,4,5,6,4,5,7,5,0],.palette #[0,1,2,3,2,1,4,4,1,0,4,1,5,1,0],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.pivot 1 [(⟨1,4,true⟩,3),(⟨1,7,false⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,0,0,2,3,3,1,4,5,3,4,5,4],.palette #[0,1,0,0,0,2,3,4,1,0,2,4,0,2,5],.palette #[0,1,0,0,0,2,3,4,5,6,7,4,6,7,0],.palette #[0,1,0,2,0,3,4,4,1,0,3,4,0,3,0],.dual ⟨#[-1,0,-1,1,-1,1,1,1],0⟩,.palette #[0,1,0,0,0,2,3,3,1,4,3,5,6,5,4],.palette #[0,1,0,0,0,2,3,4,1,0,4,2,0,2,5],.palette #[0,1,0,0,0,2,3,4,5,6,4,7,8,7,0],.palette #[0,1,0,2,0,3,4,4,1,0,4,3,0,3,0],.palette #[0,0,0,1,0,2,3,1,0,0,1,4,5,4,0],.palette #[0,0,0,1,0,2,3,2,0,0,2,4,5,4,0],.palette #[0,0,0,1,0,2,3,3,0,0,3,4,5,4,0],.palette #[0,1,0,2,0,3,0,1,0,0,1,4,5,4,0],.palette #[0,1,0,2,0,3,0,2,0,0,2,4,5,4,0],.palette #[0,1,0,2,0,3,0,3,0,0,3,4,5,4,0],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c80,(.cut 1)),0),((c80,(.cut 3)),1),((c80,(.cut 5)),2),((c80,.anchor),5),((c80,.half),6),((c93,(.cut 1)),7),((c93,(.cut 3)),8),((c93,(.cut 5)),9),((c93,.anchor),10),((c93,.half),11),((c94,(.cut 1)),12),((c94,(.cut 3)),13),((c94,(.cut 5)),14),((c94,.anchor),15),((c94,.half),11),((c81,(.cut 0)),16),((c82,(.cut 0)),16),((c83,(.cut 0)),17),((c84,(.cut 0)),18),((c85,(.cut 0)),17),((c86,(.cut 0)),18),((c87,(.cut 0)),19),((c88,(.cut 0)),19),((c89,(.cut 0)),20),((c90,(.cut 0)),21),((c91,(.cut 0)),20),((c92,(.cut 0)),21),((c95,(.cut 0)),22)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C80To95
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C80To95.rejects
