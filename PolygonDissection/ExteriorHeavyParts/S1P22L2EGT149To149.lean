import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT149To149
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c149 : List Block := [⟨26941,1,44515⟩,⟨32768,2,40960⟩]
def covers := [c149]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,-1,0,1,-1],28⟩]
private def rows : List (Job × Nat) := [((c149,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t149 : RejectedPartition record.model := ⟨c149,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT149To149
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT149To149.rejects
