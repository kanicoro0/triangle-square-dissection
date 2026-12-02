import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT117To124
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c117 : List Block := [⟨32768,2,24576⟩,⟨92477,1,28131⟩]
def c119 : List Block := [⟨33410,1,29571⟩,⟨92205,1,27771⟩]
def c120 : List Block := [⟨33424,1,29592⟩,⟨92203,1,27774⟩]
def c121 : List Block := [⟨33424,1,29592⟩,⟨92205,1,27771⟩]
def c122 : List Block := [⟨33682,1,29211⟩,⟨92205,1,27771⟩]
def c123 : List Block := [⟨33684,1,29214⟩,⟨92203,1,27774⟩]
def c124 : List Block := [⟨33744,1,29304⟩,⟨92203,1,27774⟩]
def covers := [c117,c119,c120,c121,c122,c123,c124]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,-1,0,1,-1],28⟩,.palette #[13,15,13,13,12,13,12,9,12,9,12,13,12,13,14,15,13],.palette #[13,13,12,13,15,13,12,9,12,9,12,13,12,13,14,15,13],.palette #[13,12,13,13,15,13,12,9,12,9,12,13,12,13,14,15,13],.palette #[13,15,13,13,15,13,12,9,9,9,12,13,12,13,14,15,13],.palette #[13,13,15,13,15,13,12,9,9,9,12,13,12,13,14,15,13],.palette #[13,13,12,13,15,13,15,9,9,9,12,13,12,13,14,15,13]]
private def groups : List PartitionJobs := [(c117,[((.cut 0),0)]),(c119,[((.cut 0),1)]),(c120,[((.cut 0),2)]),(c121,[((.cut 0),3)]),(c122,[((.cut 0),4)]),(c123,[((.cut 0),5)]),(c124,[((.cut 0),6)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t117 : RejectedPartition record.model := ⟨c117,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t123 : RejectedPartition record.model := ⟨c123,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT117To124
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT117To124.rejects
