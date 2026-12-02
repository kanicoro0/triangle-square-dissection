import PolygonDissection.ExteriorHeavyParts.S2P0L9Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.ZEGL121To278
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c121 : List Block := [⟨65536,2,163840⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨59735,1,165628⟩]
def c266 : List Block := [⟨16416,2,217136⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨108885,1,218879⟩]
def c278 : List Block := [⟨8224,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨117077,1,26367⟩]
def covers := [c121,c266,c278]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,-1,1,1,0,-1],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c121,[((.cut 0),0)]),(c266,[((.cut 0),1)]),(c278,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.ZEGL121To278
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.ZEGL121To278.rejects
