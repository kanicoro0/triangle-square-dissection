import PolygonDissection.ExteriorHeavyParts.S2P1L156Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.C11ZEGT3To18
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c3 : List Block := [⟨320,2,123072⟩,⟨642,1,2499⟩,⟨57365,1,208959⟩]
def c5 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨100648,2,222972⟩]
def c6 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨100680,2,198348⟩]
def c7 : List Block := [⟨642,1,2499⟩,⟨34824,2,177676⟩,⟨90133,1,217151⟩]
def c8 : List Block := [⟨642,1,2499⟩,⟨35144,2,218828⟩,⟨90133,1,217151⟩]
def c9 : List Block := [⟨962,1,125187⟩,⟨34824,2,177676⟩,⟨90133,1,217151⟩]
def c10 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨100648,2,222972⟩]
def c11 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨100680,2,198348⟩]
def c12 : List Block := [⟨1154,1,2883⟩,⟨35144,2,218828⟩,⟨90133,1,217151⟩]
def c13 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩]
def c14 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67906,2,210627⟩]
def c17 : List Block := [⟨24597,1,196671⟩,⟨33410,1,14787⟩,⟨67912,2,210636⟩]
def c18 : List Block := [⟨24597,1,196671⟩,⟨33922,1,15171⟩,⟨67912,2,210636⟩]
def covers := [c3,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c17,c18]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,-1,-1],0⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.pivot 2 [(⟨2,3,true⟩,1),(⟨2,12,true⟩,2),(⟨2,17,true⟩,3)],.pivot 0 [(⟨0,14,false⟩,4),(⟨0,16,false⟩,4)],.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.dual ⟨#[-1,0,0,1,-1,0,1,-1,0],0⟩]
private def groups : List PartitionJobs := [(c3,[((.cut 0),0)]),(c5,[((.cut 0),0)]),(c6,[((.cut 0),0)]),(c7,[((.cut 0),0)]),(c8,[((.cut 0),0)]),(c9,[((.cut 0),5)]),(c10,[((.cut 0),0)]),(c11,[((.cut 0),0)]),(c12,[((.cut 0),0)]),(c13,[((.cut 0),6)]),(c14,[((.cut 0),7)]),(c17,[((.cut 0),8)]),(c18,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.C11ZEGT3To18
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.C11ZEGT3To18.rejects
