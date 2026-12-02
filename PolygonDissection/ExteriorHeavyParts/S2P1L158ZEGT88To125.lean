import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT88To125
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c88 : List Block := [⟨642,1,2499⟩,⟨41288,2,184524⟩,⟨215061,1,185919⟩]
def c89 : List Block := [⟨642,1,2499⟩,⟨43048,2,210492⟩,⟨82197,1,119039⟩]
def c90 : List Block := [⟨642,1,2499⟩,⟨49429,1,110847⟩,⟨206920,2,112140⟩]
def c91 : List Block := [⟨642,1,2499⟩,⟨51221,1,13887⟩,⟨131072,2,163840⟩]
def c92 : List Block := [⟨642,1,2499⟩,⟨51221,1,13887⟩,⟨205128,2,12492⟩]
def c93 : List Block := [⟨642,1,2499⟩,⟨51485,1,112371⟩,⟨196608,2,184320⟩]
def c94 : List Block := [⟨642,1,2499⟩,⟨51485,1,112371⟩,⟨204864,2,110592⟩]
def c95 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨198664,2,185868⟩]
def c96 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨198984,2,210636⟩]
def c97 : List Block := [⟨642,1,2499⟩,⟨59741,1,186099⟩,⟨196608,2,184320⟩]
def c98 : List Block := [⟨642,1,2499⟩,⟨106824,2,164044⟩,⟨149525,1,165439⟩]
def c99 : List Block := [⟨642,1,2499⟩,⟨125277,1,165619⟩,⟨131072,2,163840⟩]
def c100 : List Block := [⟨704,1,27072⟩,⟨2050,2,1539⟩,⟨16661,1,98559⟩]
def c102 : List Block := [⟨704,1,27072⟩,⟨2050,2,1539⟩,⟨253973,1,122943⟩]
def c104 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨248093,1,222963⟩]
def c105 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨106762,2,188623⟩]
def c106 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨131072,2,163840⟩]
def c107 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨229634,2,221379⟩]
def c108 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨237570,2,122883⟩]
def c109 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨237834,2,24783⟩]
def c110 : List Block := [⟨704,1,27072⟩,⟨18711,1,100092⟩,⟨237576,2,122892⟩]
def c111 : List Block := [⟨906,1,100623⟩,⟨2080,2,1584⟩,⟨253973,1,122943⟩]
def c112 : List Block := [⟨906,1,100623⟩,⟨2112,2,26112⟩,⟨253973,1,122943⟩]
def c113 : List Block := [⟨906,1,100623⟩,⟨32768,2,12288⟩,⟨223317,1,112191⟩]
def c114 : List Block := [⟨962,1,125187⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩]
def c116 : List Block := [⟨962,1,125187⟩,⟨40968,2,208908⟩,⟨215061,1,185919⟩]
def c117 : List Block := [⟨962,1,125187⟩,⟨57365,1,208959⟩,⟨198664,2,185868⟩]
def c118 : List Block := [⟨1154,1,2883⟩,⟨2344,2,100092⟩,⟨253973,1,122943⟩]
def c119 : List Block := [⟨1154,1,2883⟩,⟨2376,2,124620⟩,⟨57365,1,208959⟩]
def c120 : List Block := [⟨1154,1,2883⟩,⟨2376,2,124620⟩,⟨253973,1,122943⟩]
def c124 : List Block := [⟨1154,1,2883⟩,⟨18773,1,124671⟩,⟨237576,2,122892⟩]
def c125 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
def covers := [c88,c89,c90,c91,c92,c93,c94,c95,c96,c97,c98,c99,c100,c102,c104,c105,c106,c107,c108,c109,c110,c111,c112,c113,c114,c116,c117,c118,c119,c120,c124,c125]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8195⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,3),(⟨5,9,false⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[4,1,4,5,4,5,6,6,17,6,12,11,12,13,14,17,17,17],.palette #[2,1,2,12,11,12,6,6,17,6,12,11,12,13,14,17,17,17],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,7),(⟨2,10,false⟩,8)],.pivot 2 [(⟨2,5,true⟩,7),(⟨2,9,true⟩,8)],.pivot 3 [(⟨2,3,true⟩,4),(⟨3,9,false⟩,9),(⟨3,10,true⟩,10)],.pivot 13 [(⟨6,13,false⟩,11),(⟨7,13,true⟩,11)],.palette #[11,1,11,3,11,12,6,6,13,6,12,11,12,13,14,13,13,13],.pivot 1 [(⟨0,1,true⟩,13),(⟨1,3,false⟩,4)],.dual ⟨#[1,-1,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8192⟩,.pivot 15 [(⟨0,15,true⟩,15),(⟨2,15,true⟩,16)],.pivot 2 [(⟨0,2,false⟩,16),(⟨2,15,true⟩,16)],.pivot 1 [(⟨1,3,false⟩,17),(⟨1,15,false⟩,15),(⟨1,16,true⟩,18)],.pivot 12 [(⟨12,17,false⟩,19),(⟨12,17,true⟩,19)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,0,1,0,-1,0,1,-1,-1],32⟩,.dual ⟨#[-1,0,1,0,-1,0,1,-1,-1],16⟩,.pivot 4 [(⟨4,5,true⟩,5),(⟨4,12,false⟩,23),(⟨4,17,true⟩,24)],.pivot 0 [(⟨0,13,true⟩,25),(⟨0,16,false⟩,25)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.pivot 0 [(⟨0,14,false⟩,4),(⟨0,15,true⟩,4)],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.pivot 2 [(⟨2,3,true⟩,5),(⟨2,12,false⟩,29),(⟨2,17,true⟩,30)],.pivot 0 [(⟨0,13,true⟩,31),(⟨0,16,false⟩,31)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c88,[((.cut 0),0)]),(c89,[((.cut 0),0)]),(c90,[((.cut 0),0)]),(c91,[((.cut 0),0)]),(c92,[((.cut 0),0)]),(c93,[((.cut 0),0)]),(c94,[((.cut 0),0)]),(c95,[((.cut 0),0)]),(c96,[((.cut 0),0)]),(c97,[((.cut 0),0)]),(c98,[((.cut 0),0)]),(c99,[((.cut 0),0)]),(c100,[((.cut 0),1)]),(c102,[((.cut 0),2)]),(c104,[((.cut 0),4)]),(c105,[((.cut 0),5)]),(c106,[((.cut 0),5)]),(c107,[((.cut 1),6),((.cut 13),2),((.cut 3),2),(.anchor,12),(.half,0)]),(c108,[((.cut 0),5)]),(c109,[((.cut 0),14)]),(c110,[((.cut 0),1)]),(c111,[((.cut 0),20)]),(c112,[((.cut 0),20)]),(c113,[((.cut 0),21)]),(c114,[((.cut 1),22),((.cut 13),26),((.cut 3),0),(.anchor,1),(.half,27)]),(c116,[((.cut 0),28)]),(c117,[((.cut 0),32)]),(c118,[((.cut 0),0)]),(c119,[((.cut 0),0)]),(c120,[((.cut 0),0)]),(c124,[((.cut 1),0),((.cut 13),0),((.cut 3),33),(.anchor,34),(.half,35)]),(c125,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t102 : RejectedPartition record.model := ⟨c102,rejects _ (by decide +kernel)⟩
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
def t118 : RejectedPartition record.model := ⟨c118,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
def t125 : RejectedPartition record.model := ⟨c125,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT88To125
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT88To125.rejects
