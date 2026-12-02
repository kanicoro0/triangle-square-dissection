import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT319To321
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c319 : List Block := [⟨24898,2,164035⟩,⟨37896,1,167692⟩]
def c321 : List Block := [⟨26911,1,190192⟩,⟨32768,2,163840⟩]
def covers := [c319,c321]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩]
private def groups : List PartitionJobs := [(c319,[((.cut 0),0)]),(c321,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t319 : RejectedPartition record.model := ⟨c319,rejects _ (by decide +kernel)⟩
def t321 : RejectedPartition record.model := ⟨c321,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT319To321
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT319To321.rejects
