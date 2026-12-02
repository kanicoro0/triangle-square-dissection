import PolygonDissection.ExteriorHeavyParts.S2P0L163Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.EGL104To104
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c104 : List Block := [⟨16416,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨43349,1,26367⟩]
def covers := [c104]
private def nodes : Array Node := #[.dual ⟨#[-1,-1,0,1,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c104,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.EGL104To104
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.EGL104To104.rejects
