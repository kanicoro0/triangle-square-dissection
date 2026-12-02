import PolygonDissection.ExteriorHeavyParts.S1P24L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGL205To207
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c205 : List Block := [⟨320,2,480⟩,⟨33412,1,45958⟩,⟨13330,1,56859⟩,⟨18473,1,27773⟩]
def c207 : List Block := [⟨272,2,408⟩,⟨33412,1,45958⟩,⟨13378,1,56931⟩,⟨18473,1,27773⟩]
def covers := [c205,c207]
private def nodes : Array Node := #[.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,1,0,1,1,0,2],.pivot 1 [(⟨1,9,true⟩,0),(⟨1,12,false⟩,0),(⟨1,15,true⟩,1)],.dual ⟨#[1,0,-1,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,3,0,1,4,5,4,1,0,1,1,0,2],.pivot 1 [(⟨1,9,true⟩,3),(⟨1,12,false⟩,3),(⟨1,15,true⟩,4)]]
private def rows : List (Job × Nat) := [((c205,(.cut 0)),2),((c207,(.cut 0)),5)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGL205To207
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGL205To207.rejects
