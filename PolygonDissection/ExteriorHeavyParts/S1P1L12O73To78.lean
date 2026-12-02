import PolygonDissection.ExteriorHeavyParts.S1P1L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.O73To78
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c73 : List Block := [⟨320,2,12480⟩,⟨672,1,1520⟩,⟨31775,1,13616⟩]
def c78 : List Block := [⟨672,1,1520⟩,⟨264,2,204⟩,⟨31831,1,1340⟩]
def covers := [c73,c78]
private def nodes : Array Node := #[.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,0),(⟨4,10,false⟩,0)]]
private def rows : List (Job × Nat) := [((c73,(.cut 0)),1),((c78,(.cut 0)),1)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.O73To78
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P1L12.O73To78.rejects
