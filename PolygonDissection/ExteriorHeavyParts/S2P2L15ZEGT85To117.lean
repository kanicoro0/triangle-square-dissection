import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT85To117
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c85 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
def c86 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩]
def c87 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
def c88 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨16384,2,20480⟩]
def c89 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨16672,2,119024⟩]
def c90 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨24608,2,217136⟩]
def c91 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨24928,2,176368⟩]
def c92 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨32768,2,163840⟩]
def c93 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨49152,2,184320⟩]
def c94 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨49472,2,209088⟩]
def c95 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨57346,2,122883⟩]
def c96 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨57408,2,110592⟩]
def c97 : List Block := [⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨57666,2,195⟩]
def c98 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨8256,2,221184⟩]
def c99 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨24608,2,217136⟩]
def c100 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨49152,2,184320⟩]
def c101 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨57408,2,110592⟩]
def c102 : List Block := [⟨648,1,2508⟩,⟨2389,1,124671⟩,⟨57346,2,122883⟩]
def c103 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨51221,1,185919⟩]
def c104 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
def c105 : List Block := [⟨648,1,2508⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
def c106 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨51221,1,185919⟩]
def c107 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨51479,1,222972⟩]
def c108 : List Block := [⟨648,1,2508⟩,⟨10263,1,210492⟩,⟨16672,2,119024⟩]
def c109 : List Block := [⟨648,1,2508⟩,⟨10293,1,198159⟩,⟨16384,2,20480⟩]
def c110 : List Block := [⟨648,1,2508⟩,⟨10325,1,222783⟩,⟨16672,2,119024⟩]
def c111 : List Block := [⟨648,1,2508⟩,⟨10325,1,222783⟩,⟨49152,2,184320⟩]
def c112 : List Block := [⟨648,1,2508⟩,⟨10583,1,186108⟩,⟨49152,2,184320⟩]
def c113 : List Block := [⟨648,1,2508⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
def c114 : List Block := [⟨648,1,2508⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
def c116 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨32768,2,163840⟩]
def c117 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨57346,2,122883⟩]
def covers := [c85,c86,c87,c88,c89,c90,c91,c92,c93,c94,c95,c96,c97,c98,c99,c100,c101,c102,c103,c104,c105,c106,c107,c108,c109,c110,c111,c112,c113,c114,c116,c117]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩]
private def groups : List PartitionJobs := [(c85,[((.cut 0),0)]),(c86,[((.cut 0),0)]),(c87,[((.cut 0),0)]),(c88,[((.cut 0),0)]),(c89,[((.cut 0),1)]),(c90,[((.cut 0),0)]),(c91,[((.cut 0),1)]),(c92,[((.cut 0),0)]),(c93,[((.cut 0),0)]),(c94,[((.cut 0),1)]),(c95,[((.cut 0),0)]),(c96,[((.cut 0),0)]),(c97,[((.cut 0),1)]),(c98,[((.cut 0),2)]),(c99,[((.cut 0),2)]),(c100,[((.cut 0),2)]),(c101,[((.cut 0),2)]),(c102,[((.cut 0),2)]),(c103,[((.cut 0),0)]),(c104,[((.cut 0),2)]),(c105,[((.cut 0),2)]),(c106,[((.cut 0),0)]),(c107,[((.cut 0),2)]),(c108,[((.cut 0),1)]),(c109,[((.cut 0),0)]),(c110,[((.cut 0),1)]),(c111,[((.cut 0),0)]),(c112,[((.cut 0),2)]),(c113,[((.cut 0),0)]),(c114,[((.cut 0),2)]),(c116,[((.cut 0),3)]),(c117,[((.cut 0),3)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t89 : RejectedPartition record.model := ⟨c89,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t91 : RejectedPartition record.model := ⟨c91,rejects _ (by decide +kernel)⟩
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
def t94 : RejectedPartition record.model := ⟨c94,rejects _ (by decide +kernel)⟩
def t95 : RejectedPartition record.model := ⟨c95,rejects _ (by decide +kernel)⟩
def t96 : RejectedPartition record.model := ⟨c96,rejects _ (by decide +kernel)⟩
def t97 : RejectedPartition record.model := ⟨c97,rejects _ (by decide +kernel)⟩
def t98 : RejectedPartition record.model := ⟨c98,rejects _ (by decide +kernel)⟩
def t99 : RejectedPartition record.model := ⟨c99,rejects _ (by decide +kernel)⟩
def t100 : RejectedPartition record.model := ⟨c100,rejects _ (by decide +kernel)⟩
def t101 : RejectedPartition record.model := ⟨c101,rejects _ (by decide +kernel)⟩
def t102 : RejectedPartition record.model := ⟨c102,rejects _ (by decide +kernel)⟩
def t103 : RejectedPartition record.model := ⟨c103,rejects _ (by decide +kernel)⟩
def t104 : RejectedPartition record.model := ⟨c104,rejects _ (by decide +kernel)⟩
def t105 : RejectedPartition record.model := ⟨c105,rejects _ (by decide +kernel)⟩
def t106 : RejectedPartition record.model := ⟨c106,rejects _ (by decide +kernel)⟩
def t107 : RejectedPartition record.model := ⟨c107,rejects _ (by decide +kernel)⟩
def t108 : RejectedPartition record.model := ⟨c108,rejects _ (by decide +kernel)⟩
def t109 : RejectedPartition record.model := ⟨c109,rejects _ (by decide +kernel)⟩
def t110 : RejectedPartition record.model := ⟨c110,rejects _ (by decide +kernel)⟩
def t111 : RejectedPartition record.model := ⟨c111,rejects _ (by decide +kernel)⟩
def t112 : RejectedPartition record.model := ⟨c112,rejects _ (by decide +kernel)⟩
def t113 : RejectedPartition record.model := ⟨c113,rejects _ (by decide +kernel)⟩
def t114 : RejectedPartition record.model := ⟨c114,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
def t117 : RejectedPartition record.model := ⟨c117,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT85To117
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT85To117.rejects
