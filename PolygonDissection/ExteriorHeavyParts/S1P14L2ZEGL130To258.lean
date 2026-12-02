import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGL130To258
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c130 : List Block := [⟨43040,1,48688⟩,⟨4104,2,3084⟩,⟨642,1,29123⟩,⟨17749,1,50175⟩]
def c258 : List Block := [⟨2592,1,1968⟩,⟨1032,2,780⟩,⟨41090,1,51267⟩,⟨20821,1,52479⟩]
def covers := [c130,c258]
private def nodes : Array Node := #[.dual ⟨#[-1,0,-1,1,1,0,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,0,1,1,-1],0⟩]
private def groups : List PartitionJobs := [(c130,[((.cut 0),0)]),(c258,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGL130To258
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.ZEGL130To258.rejects
