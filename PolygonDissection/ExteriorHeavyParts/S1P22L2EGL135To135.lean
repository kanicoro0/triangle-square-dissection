import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGL135To135
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c135 : List Block := [⟨2112,2,3168⟩,⟨37892,1,48646⟩,⟨914,1,29211⟩,⟨24617,1,49277⟩]
def covers := [c135]
private def nodes : Array Node := #[.palette #[0,1,2,0,1,0,3,1,1,1,4,5,4,0,6,2],.dual ⟨#[0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩]
private def rows : List (Job × Nat) := [((c135,(.cut 5)),0),((c135,.anchor),1),((c135,.half),2)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGL135To135
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGL135To135.rejects
