import PolygonDissection.ExteriorHeavyParts.S1P4L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGL27To202
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c27 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨34442,1,53967⟩,⟨16661,1,255⟩]
def c124 : List Block := [⟨1216,1,54080⟩,⟨33312,2,41392⟩,⟨10506,1,32463⟩,⟨20501,1,3135⟩]
def c202 : List Block := [⟨10848,1,57264⟩,⟨4104,2,3084⟩,⟨1154,1,29507⟩,⟨49429,1,41215⟩]
def covers := [c27,c124,c202]
private def nodes : Array Node := #[.palette #[0,1,0,1,0,2,3,3,1,4,3,1,5,1,6,4],.palette #[0,1,2,1,0,3,4,4,1,5,4,1,2,1,6,5],.dual ⟨#[-1,-1,0,0,0,1,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,1),(⟨0,10,true⟩,2),(⟨0,11,false⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,1,0,1,-1,0,-1,-1],0⟩,.pivot 14 [(⟨9,14,true⟩,5),(⟨12,14,false⟩,5)],.dual ⟨#[-1,0,-1,1,-1,0,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c124,(.cut 1)),0),((c124,.anchor),3),((c124,.half),4),((c27,(.cut 0)),6),((c202,(.cut 0)),7)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGL27To202
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGL27To202.rejects
