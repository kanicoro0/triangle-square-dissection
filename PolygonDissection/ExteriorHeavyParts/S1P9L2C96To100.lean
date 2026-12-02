import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C96To100
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c96 : List Block := [⟨320,2,49344⟩,⟨9248,1,6960⟩,⟨2178,1,30275⟩,⟨21021,1,44467⟩]
def c97 : List Block := [⟨2240,1,54848⟩,⟨9224,1,6924⟩,⟨258,2,24771⟩,⟨21045,1,44431⟩]
def c98 : List Block := [⟨1216,1,54080⟩,⟨10248,1,7692⟩,⟨258,2,24771⟩,⟨21045,1,44431⟩]
def c99 : List Block := [⟨320,2,49344⟩,⟨10248,1,7692⟩,⟨1154,1,29507⟩,⟨21045,1,44431⟩]
def c100 : List Block := [⟨320,2,49344⟩,⟨9224,1,6924⟩,⟨2178,1,30275⟩,⟨21045,1,44431⟩]
def covers := [c96,c97,c98,c99,c100]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,0,3,3,1,4,5,3,4,5,4],.palette #[0,1,0,2,0,0,3,4,1,0,2,4,0,2,5],.palette #[0,1,0,2,0,0,3,4,5,6,7,4,6,7,0],.palette #[0,1,0,2,0,3,4,4,1,0,2,4,0,2,0],.dual ⟨#[-1,-1,0,1,-1,1,1,1],0⟩,.palette #[0,1,0,2,0,0,3,3,1,4,3,5,6,5,4],.palette #[0,1,0,2,0,0,3,4,1,0,4,2,0,2,5],.palette #[0,1,0,2,0,0,3,4,5,6,4,7,8,7,0],.palette #[0,1,0,2,0,3,4,4,1,0,4,2,0,2,0],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c97,(.cut 1)),0),((c97,(.cut 3)),1),((c97,(.cut 5)),2),((c97,.anchor),3),((c97,.half),4),((c98,(.cut 1)),5),((c98,(.cut 3)),6),((c98,(.cut 5)),7),((c98,.anchor),8),((c98,.half),4),((c96,(.cut 0)),9),((c99,(.cut 0)),10),((c100,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C96To100
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C96To100.rejects
