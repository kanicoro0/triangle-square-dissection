import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT166To197
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c166 : List Block := [⟨648,1,2508⟩,⟨57653,1,217295⟩,⟨67586,2,112131⟩]
def c167 : List Block := [⟨648,1,2508⟩,⟨59445,1,218639⟩,⟨65794,2,110787⟩]
def c168 : List Block := [⟨648,1,2508⟩,⟨65536,2,98304⟩,⟨190807,1,100092⟩]
def c169 : List Block := [⟨648,1,2508⟩,⟨65794,2,110787⟩,⟨182293,1,185919⟩]
def c170 : List Block := [⟨648,1,2508⟩,⟨65856,2,123072⟩,⟨182293,1,185919⟩]
def c171 : List Block := [⟨648,1,2508⟩,⟨74050,2,184515⟩,⟨149525,1,165439⟩]
def c172 : List Block := [⟨648,1,2508⟩,⟨74050,2,184515⟩,⟨182293,1,185919⟩]
def c173 : List Block := [⟨648,1,2508⟩,⟨82197,1,98559⟩,⟨174146,2,99843⟩]
def c174 : List Block := [⟨648,1,2508⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
def c175 : List Block := [⟨648,1,2508⟩,⟨84247,1,112380⟩,⟨172096,2,110592⟩]
def c176 : List Block := [⟨648,1,2508⟩,⟨84309,1,124671⟩,⟨172034,2,122883⟩]
def c177 : List Block := [⟨648,1,2508⟩,⟨92503,1,186108⟩,⟨163840,2,184320⟩]
def c178 : List Block := [⟨704,1,27072⟩,⟨8200,2,196620⟩,⟨18453,1,1599⟩]
def c179 : List Block := [⟨704,1,27072⟩,⟨8200,2,196620⟩,⟨18741,1,1743⟩]
def c180 : List Block := [⟨704,1,27072⟩,⟨8488,2,196860⟩,⟨18453,1,1599⟩]
def c181 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨65536,2,98304⟩]
def c182 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨65800,2,98508⟩]
def c183 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨106498,2,188419⟩]
def c184 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨106762,2,188623⟩]
def c185 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨229634,2,221379⟩]
def c186 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨237570,2,24579⟩]
def c187 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨237834,2,24783⟩]
def c188 : List Block := [⟨704,1,27072⟩,⟨18717,1,1779⟩,⟨106498,2,188419⟩]
def c189 : List Block := [⟨704,1,27072⟩,⟨18717,1,1779⟩,⟨237570,2,24579⟩]
def c190 : List Block := [⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨231426,2,222723⟩]
def c191 : List Block := [⟨704,1,27072⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
def c192 : List Block := [⟨704,1,27072⟩,⟨84253,1,100083⟩,⟨172034,2,122883⟩]
def c193 : List Block := [⟨936,1,2364⟩,⟨8194,2,208899⟩,⟨116757,1,120383⟩]
def c194 : List Block := [⟨936,1,2364⟩,⟨8256,2,221184⟩,⟨116757,1,120383⟩]
def c195 : List Block := [⟨936,1,2364⟩,⟨24597,1,196671⟩,⟨231426,2,222723⟩]
def c196 : List Block := [⟨936,1,2364⟩,⟨26709,1,222783⟩,⟨98304,2,118784⟩]
def c197 : List Block := [⟨936,1,2364⟩,⟨51221,1,22079⟩,⟨65536,2,98304⟩]
def covers := [c166,c167,c168,c169,c170,c171,c172,c173,c174,c175,c176,c177,c178,c179,c180,c181,c182,c183,c184,c185,c186,c187,c188,c189,c190,c191,c192,c193,c194,c195,c196,c197]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,3),(⟨5,9,false⟩,3)],.palette #[11,17,4,3,4,17,6,6,17,6,17,11,17,13,14,17,17,17],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 1 [(⟨1,4,true⟩,5),(⟨1,10,true⟩,6)],.pivot 1 [(⟨1,4,true⟩,5),(⟨1,9,false⟩,6)],.pivot 0 [(⟨0,1,true⟩,4),(⟨0,9,true⟩,7),(⟨0,10,false⟩,8)],.palette #[11,16,4,3,4,16,6,6,16,6,16,11,16,13,14,16,16,16],.pivot 1 [(⟨1,4,true⟩,10),(⟨1,10,true⟩,6)],.pivot 1 [(⟨1,4,true⟩,10),(⟨1,9,false⟩,6)],.pivot 0 [(⟨0,1,true⟩,4),(⟨0,9,true⟩,11),(⟨0,10,false⟩,12)],.pivot 12 [(⟨12,15,false⟩,9),(⟨12,15,true⟩,13)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[11,17,11,5,11,5,6,6,8,6,17,11,17,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,19),(⟨5,9,false⟩,19)],.palette #[2,17,2,12,11,12,6,6,17,6,12,11,12,13,14,17,17,17],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,21),(⟨2,10,false⟩,22)],.pivot 2 [(⟨2,5,true⟩,21),(⟨2,9,true⟩,22)],.pivot 3 [(⟨2,3,true⟩,20),(⟨3,9,false⟩,23),(⟨3,10,true⟩,24)],.pivot 13 [(⟨6,13,false⟩,25),(⟨7,13,true⟩,25)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.pivot 1 [(⟨0,1,true⟩,20),(⟨1,3,false⟩,20)],.palette #[16,13,16,5,16,5,17,9,9,9,17,16,17,13,14,16,16,17],.palette #[16,17,16,5,16,5,13,9,9,9,17,16,17,13,14,16,16,17],.palette #[13,17,13,5,13,5,6,9,9,9,6,17,6,13,14,17,17,17],.palette #[13,17,13,5,13,5,13,9,9,9,17,13,17,13,14,16,16,17],.palette #[15,13,15,5,15,5,13,9,9,9,13,15,13,13,14,15,16,13]]
private def groups : List PartitionJobs := [(c166,[((.cut 0),0)]),(c167,[((.cut 0),0)]),(c168,[((.cut 0),0)]),(c169,[((.cut 0),0)]),(c170,[((.cut 0),0)]),(c171,[((.cut 0),0)]),(c172,[((.cut 0),0)]),(c173,[((.cut 0),0)]),(c174,[((.cut 0),0)]),(c175,[((.cut 0),0)]),(c176,[((.cut 0),0)]),(c177,[((.cut 0),0)]),(c178,[((.cut 1),1),((.cut 13),2),((.cut 3),2),(.anchor,14),(.half,15)]),(c179,[((.cut 0),16)]),(c180,[((.cut 0),17)]),(c181,[((.cut 0),18)]),(c182,[((.cut 0),18)]),(c183,[((.cut 0),18)]),(c184,[((.cut 0),18)]),(c185,[((.cut 1),1),((.cut 13),2),((.cut 3),2),(.anchor,26),(.half,27)]),(c186,[((.cut 0),2)]),(c187,[((.cut 0),28)]),(c188,[((.cut 0),18)]),(c189,[((.cut 0),2)]),(c190,[((.cut 0),2)]),(c191,[((.cut 0),2)]),(c192,[((.cut 0),2)]),(c193,[((.cut 0),29)]),(c194,[((.cut 0),30)]),(c195,[((.cut 0),31)]),(c196,[((.cut 0),32)]),(c197,[((.cut 0),33)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t166 : RejectedPartition record.model := ⟨c166,rejects _ (by decide +kernel)⟩
def t167 : RejectedPartition record.model := ⟨c167,rejects _ (by decide +kernel)⟩
def t168 : RejectedPartition record.model := ⟨c168,rejects _ (by decide +kernel)⟩
def t169 : RejectedPartition record.model := ⟨c169,rejects _ (by decide +kernel)⟩
def t170 : RejectedPartition record.model := ⟨c170,rejects _ (by decide +kernel)⟩
def t171 : RejectedPartition record.model := ⟨c171,rejects _ (by decide +kernel)⟩
def t172 : RejectedPartition record.model := ⟨c172,rejects _ (by decide +kernel)⟩
def t173 : RejectedPartition record.model := ⟨c173,rejects _ (by decide +kernel)⟩
def t174 : RejectedPartition record.model := ⟨c174,rejects _ (by decide +kernel)⟩
def t175 : RejectedPartition record.model := ⟨c175,rejects _ (by decide +kernel)⟩
def t176 : RejectedPartition record.model := ⟨c176,rejects _ (by decide +kernel)⟩
def t177 : RejectedPartition record.model := ⟨c177,rejects _ (by decide +kernel)⟩
def t178 : RejectedPartition record.model := ⟨c178,rejects _ (by decide +kernel)⟩
def t179 : RejectedPartition record.model := ⟨c179,rejects _ (by decide +kernel)⟩
def t180 : RejectedPartition record.model := ⟨c180,rejects _ (by decide +kernel)⟩
def t181 : RejectedPartition record.model := ⟨c181,rejects _ (by decide +kernel)⟩
def t182 : RejectedPartition record.model := ⟨c182,rejects _ (by decide +kernel)⟩
def t183 : RejectedPartition record.model := ⟨c183,rejects _ (by decide +kernel)⟩
def t184 : RejectedPartition record.model := ⟨c184,rejects _ (by decide +kernel)⟩
def t185 : RejectedPartition record.model := ⟨c185,rejects _ (by decide +kernel)⟩
def t186 : RejectedPartition record.model := ⟨c186,rejects _ (by decide +kernel)⟩
def t187 : RejectedPartition record.model := ⟨c187,rejects _ (by decide +kernel)⟩
def t188 : RejectedPartition record.model := ⟨c188,rejects _ (by decide +kernel)⟩
def t189 : RejectedPartition record.model := ⟨c189,rejects _ (by decide +kernel)⟩
def t190 : RejectedPartition record.model := ⟨c190,rejects _ (by decide +kernel)⟩
def t191 : RejectedPartition record.model := ⟨c191,rejects _ (by decide +kernel)⟩
def t192 : RejectedPartition record.model := ⟨c192,rejects _ (by decide +kernel)⟩
def t193 : RejectedPartition record.model := ⟨c193,rejects _ (by decide +kernel)⟩
def t194 : RejectedPartition record.model := ⟨c194,rejects _ (by decide +kernel)⟩
def t195 : RejectedPartition record.model := ⟨c195,rejects _ (by decide +kernel)⟩
def t196 : RejectedPartition record.model := ⟨c196,rejects _ (by decide +kernel)⟩
def t197 : RejectedPartition record.model := ⟨c197,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT166To197
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT166To197.rejects
