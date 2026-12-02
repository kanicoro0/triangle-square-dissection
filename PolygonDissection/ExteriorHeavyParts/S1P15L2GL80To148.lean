import PolygonDissection.ExteriorHeavyParts.S1P15L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GL80To148
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c80 : List Block := [⟨24768,1,26688⟩,⟨2592,1,1968⟩,⟨1032,2,780⟩,⟨4375,1,27900⟩]
def c148 : List Block := [⟨17056,1,45552⟩,⟨264,2,204⟩,⟨10242,1,32259⟩,⟨5205,1,53055⟩]
def covers := [c80,c148]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,3,0,4,5,4,0,3,3],.palette #[0,0,0,1,0,2,3,4,0,2,5,2,0,4,6],.palette #[0,0,0,1,0,2,3,4,5,6,7,6,5,4,8],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c80,(.cut 1)),0),((c80,(.cut 3)),1),((c80,(.cut 5)),2),((c80,.anchor),3),((c80,.half),4),((c148,(.cut 0)),5)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GL80To148
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GL80To148.rejects
