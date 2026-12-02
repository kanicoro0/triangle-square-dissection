import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT96To127
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c96 : List Block := [⟨5128,1,3852⟩,⟨57623,1,188668⟩]
def c97 : List Block := [⟨5128,1,3852⟩,⟨57685,1,176383⟩]
def c98 : List Block := [⟨5128,1,3852⟩,⟨59445,1,218639⟩]
def c99 : List Block := [⟨5128,1,3852⟩,⟨117015,1,222972⟩]
def c100 : List Block := [⟨5128,1,3852⟩,⟨123159,1,24828⟩]
def c101 : List Block := [⟨5128,1,3852⟩,⟨123221,1,12543⟩]
def c102 : List Block := [⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨98562,2,221379⟩]
def c103 : List Block := [⟨5184,1,28416⟩,⟨57623,1,188668⟩]
def c104 : List Block := [⟨5184,1,28416⟩,⟨106498,2,122883⟩]
def c105 : List Block := [⟨5184,1,28416⟩,⟨123159,1,24828⟩]
def c106 : List Block := [⟨5386,1,114639⟩,⟨18453,1,1599⟩,⟨66240,1,190912⟩]
def c107 : List Block := [⟨5386,1,114639⟩,⟨57365,1,217151⟩,⟨67648,2,189952⟩]
def c108 : List Block := [⟨7178,1,14607⟩,⟨57685,1,176383⟩]
def c109 : List Block := [⟨7178,1,14607⟩,⟨123221,1,12543⟩]
def c110 : List Block := [⟨7208,1,2364⟩,⟨16661,1,98559⟩,⟨106498,2,122883⟩]
def c111 : List Block := [⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨98562,2,221379⟩]
def c112 : List Block := [⟨7208,1,2364⟩,⟨49429,1,119039⟩]
def c113 : List Block := [⟨7208,1,2364⟩,⟨57623,1,188668⟩]
def c114 : List Block := [⟨7208,1,2364⟩,⟨57685,1,176383⟩]
def c115 : List Block := [⟨7208,1,2364⟩,⟨123159,1,24828⟩]
def c116 : List Block := [⟨7208,1,2364⟩,⟨123221,1,12543⟩]
def c117 : List Block := [⟨7240,1,26892⟩,⟨16661,1,98559⟩]
def c118 : List Block := [⟨7240,1,26892⟩,⟨24597,1,196671⟩]
def c119 : List Block := [⟨7240,1,26892⟩,⟨57623,1,188668⟩]
def c120 : List Block := [⟨7240,1,26892⟩,⟨123159,1,24828⟩]
def c121 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩,⟨98952,1,186828⟩]
def c122 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩,⟨99464,1,187212⟩]
def c123 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩,⟨103432,1,188172⟩]
def c124 : List Block := [⟨8194,2,208899⟩,⟨49429,1,119039⟩,⟨70720,1,192256⟩]
def c125 : List Block := [⟨8194,2,208899⟩,⟨49429,1,119039⟩,⟨72776,1,190732⟩]
def c126 : List Block := [⟨8194,2,208899⟩,⟨51485,1,120563⟩,⟨66752,1,191296⟩]
def c127 : List Block := [⟨8194,2,208899⟩,⟨51485,1,120563⟩,⟨70720,1,192256⟩]
def covers := [c96,c97,c98,c99,c100,c101,c102,c103,c104,c105,c106,c107,c108,c109,c110,c111,c112,c113,c114,c115,c116,c117,c118,c119,c120,c121,c122,c123,c124,c125,c126,c127]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.palette #[11,12,11,12,11,5,16,9,12,9,12,11,12,13,14,13,16],.palette #[0,1,2,1,0,3,4,4,1,4,1,2,1,5,6,5,4],.dual ⟨#[-1,-1,0,-1,1,1,1,-1,-1],0⟩,.pivot 0 [(⟨0,3,true⟩,6),(⟨0,9,true⟩,7),(⟨0,10,false⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[4,3,4,3,4,5,16,9,3,9,3,16,3,13,14,13,16],.palette #[4,12,4,12,4,5,16,9,12,9,12,11,12,13,14,13,16],.dual ⟨#[-1,1,0,1,-1,0,-1,-1,-1],0⟩,.pivot 6 [(⟨6,8,false⟩,12),(⟨6,11,true⟩,12)],.pivot 0 [(⟨0,2,false⟩,11),(⟨0,16,false⟩,13)],.pivot 1 [(⟨1,3,false⟩,14),(⟨1,16,true⟩,13)],.palette #[4,3,13,3,4,5,16,7,3,7,3,16,3,13,14,13,16],.pivot 0 [(⟨0,3,true⟩,16)],.pivot 1 [(⟨1,16,true⟩,17)],.palette #[13,3,13,3,13,16,13,16,13,16,12,12,12,13,14,13,16],.palette #[13,3,13,3,13,9,13,9,13,9,12,12,12,13,14,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.palette #[13,16,13,5,13,5,6,6,16,6,12,12,12,13,14,16,16],.palette #[15,13,15,5,15,5,13,13,15,13,12,12,12,13,14,15,13],.palette #[13,13,13,5,13,5,16,16,13,16,12,12,12,13,14,13,16],.palette #[13,16,13,5,13,5,13,16,13,16,12,12,12,13,14,13,16],.palette #[13,13,13,5,13,5,6,6,13,6,12,12,12,13,14,13,13],.palette #[13,9,13,5,13,5,13,9,13,9,12,12,12,13,14,13,13],.palette #[13,13,13,6,13,16,6,16,13,16,12,12,12,13,14,13,16],.palette #[13,13,13,6,13,9,6,9,13,9,12,12,12,13,14,13,13],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,30),(⟨5,9,false⟩,30)],.palette #[11,13,11,16,11,5,11,10,11,12,10,11,12,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,0,2,0,3,2,0,3,1,4,5,5],.pivot 15 [(⟨2,15,false⟩,35),(⟨3,15,true⟩,36),(⟨9,15,true⟩,37),(⟨14,15,true⟩,38)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,40),(⟨5,6,false⟩,40)],.palette #[15,13,15,11,15,11,16,11,15,11,12,11,12,13,14,15,16],.palette #[15,13,15,16,15,9,16,9,15,9,12,12,12,13,14,15,16],.palette #[4,13,4,4,4,5,16,16,15,12,16,15,12,13,14,15,16],.palette #[11,13,11,11,11,5,16,10,11,12,10,11,12,13,14,11,16],.palette #[0,1,0,0,0,2,3,4,0,2,4,0,2,1,5,0,3],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.pivot 6 [(⟨6,9,false⟩,46),(⟨6,14,true⟩,47)]]
private def groups : List PartitionJobs := [(c96,[((.cut 0),0)]),(c97,[((.cut 0),0)]),(c98,[((.cut 0),1)]),(c99,[((.cut 0),1)]),(c100,[((.cut 0),0)]),(c101,[((.cut 0),0)]),(c102,[((.cut 0),2)]),(c103,[((.cut 0),3)]),(c104,[((.cut 0),3)]),(c105,[((.cut 0),3)]),(c106,[((.cut 1),4),((.cut 13),4),((.cut 3),5),(.anchor,8),(.half,9)]),(c107,[((.cut 1),10),((.cut 13),15),((.cut 3),11),(.anchor,18),(.half,9)]),(c108,[((.cut 0),19)]),(c109,[((.cut 0),20)]),(c110,[((.cut 0),21)]),(c111,[((.cut 0),22)]),(c112,[((.cut 0),23)]),(c113,[((.cut 0),24)]),(c114,[((.cut 0),25)]),(c115,[((.cut 0),26)]),(c116,[((.cut 0),27)]),(c117,[((.cut 0),0)]),(c118,[((.cut 0),0)]),(c119,[((.cut 0),28)]),(c120,[((.cut 0),29)]),(c121,[((.cut 0),31)]),(c122,[((.cut 1),0),((.cut 13),32),((.cut 3),33),(.anchor,34),(.half,39)]),(c123,[((.cut 0),41)]),(c124,[((.cut 0),42)]),(c125,[((.cut 0),43)]),(c126,[((.cut 1),44),((.cut 13),45),((.cut 3),33),(.anchor,0),(.half,48)]),(c127,[((.cut 0),41)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
def t117 : RejectedPartition record.model := ⟨c117,rejects _ (by decide +kernel)⟩
def t118 : RejectedPartition record.model := ⟨c118,rejects _ (by decide +kernel)⟩
def t119 : RejectedPartition record.model := ⟨c119,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t123 : RejectedPartition record.model := ⟨c123,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
def t125 : RejectedPartition record.model := ⟨c125,rejects _ (by decide +kernel)⟩
def t126 : RejectedPartition record.model := ⟨c126,rejects _ (by decide +kernel)⟩
def t127 : RejectedPartition record.model := ⟨c127,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT96To127
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT96To127.rejects
