import PolygonDissection.ExteriorHeavyParts.S2P1L156Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.C11ZEGL174To494
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c174 : List Block := [⟨65536,2,20480⟩,⟨40296,1,219644⟩,⟨642,1,2499⟩,⟨24597,1,196671⟩]
def c187 : List Block := [⟨65536,2,20480⟩,⟨39784,1,220028⟩,⟨1154,1,2883⟩,⟨24597,1,196671⟩]
def c494 : List Block := [⟨2112,2,189952⟩,⟨70952,1,122876⟩,⟨642,1,2499⟩,⟨57365,1,208959⟩]
def covers := [c174,c187,c494]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,2,2,3,2,3,2,2,2,0,4,2,5],.palette #[0,1,0,2,0,2,2,3,2,2,3,2,2,0,4,2,5],.palette #[0,1,0,2,0,2,3,4,2,4,2,3,2,0,5,0,2]]
private def groups : List PartitionJobs := [(c174,[((.cut 0),0)]),(c187,[((.cut 0),1)]),(c494,[((.cut 0),2)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.C11ZEGL174To494
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.C11ZEGL174To494.rejects
