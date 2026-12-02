import PolygonDissection.ExteriorHeavyParts.S1P15L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGL420To486
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c420 : List Block := [⟨57504,1,51312⟩,⟨2568,1,1932⟩,⟨1026,2,771⟩,⟨4437,1,52479⟩]
def c486 : List Block := [⟨43040,1,48688⟩,⟨17032,1,29132⟩,⟨258,2,195⟩,⟨5205,1,53055⟩]
def covers := [c420,c486]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,0,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩]
private def groups : List PartitionJobs := [(c420,[((.cut 0),0)]),(c486,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGL420To486
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.ZEGL420To486.rejects
