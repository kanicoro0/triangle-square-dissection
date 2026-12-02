import PolygonDissection.ExteriorHeavyParts.S1P13L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C40To41
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c40 : List Block := [⟨33440,1,29168⟩,⟨264,2,204⟩,⟨75778,1,48643⟩,⟨21589,1,53055⟩]
def c41 : List Block := [⟨288,2,240⟩,⟨33416,1,29132⟩,⟨75778,1,48643⟩,⟨21589,1,53055⟩]
def covers := [c40,c41]
private def nodes : Array Node := #[.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c40,(.cut 0)),0),((c41,(.cut 0)),1)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C40To41
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C40To41.rejects
