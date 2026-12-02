import PolygonDissection.ExteriorHeavyParts.S2P0L22Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGL329To986
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c329 : List Block := [⟨163840,2,184320⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨92503,1,186108⟩]
def c878 : List Block := [⟨49184,2,217136⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨207189,1,218879⟩]
def c974 : List Block := [⟨16416,2,196656⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨239957,1,198399⟩]
def c986 : List Block := [⟨8224,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨248149,1,26367⟩]
def covers := [c329,c878,c974,c986]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c329,[((.cut 0),0)]),(c878,[((.cut 0),1)]),(c974,[((.cut 0),1)]),(c986,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGL329To986
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGL329To986.rejects
