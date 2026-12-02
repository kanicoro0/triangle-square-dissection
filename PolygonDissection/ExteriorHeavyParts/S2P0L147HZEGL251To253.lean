import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGL251To253
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c251 : List Block := [⟨201760,1,188208⟩,⟨33416,1,113100⟩,⟨2050,2,1539⟩,⟨24917,1,221439⟩]
def c253 : List Block := [⟨197280,1,186864⟩,⟨37896,1,114444⟩,⟨2050,2,1539⟩,⟨24917,1,221439⟩]
def covers := [c251,c253]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,1,0,1,-1,-1],0⟩]
private def groups : List PartitionJobs := [(c251,[((.cut 0),0)]),(c253,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGL251To253
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGL251To253.rejects
