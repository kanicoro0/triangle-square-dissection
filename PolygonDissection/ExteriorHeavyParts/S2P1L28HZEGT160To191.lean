import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT160To191
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c160 : List Block := [⟨18453,1,1599⟩,⟨38184,1,122876⟩,⟨66240,1,190912⟩]
def c161 : List Block := [⟨18453,1,1599⟩,⟨41640,1,219644⟩]
def c162 : List Block := [⟨18453,1,1599⟩,⟨41898,1,190783⟩]
def c163 : List Block := [⟨18453,1,1599⟩,⟨41930,1,166159⟩]
def c164 : List Block := [⟨18453,1,1599⟩,⟨41960,1,178492⟩]
def c165 : List Block := [⟨18453,1,1599⟩,⟨46120,1,220988⟩,⟨66240,1,190912⟩]
def c166 : List Block := [⟨18453,1,1599⟩,⟨66178,1,178627⟩]
def c167 : List Block := [⟨18453,1,1599⟩,⟨66184,1,166348⟩]
def c168 : List Block := [⟨18453,1,1599⟩,⟨66498,1,219395⟩]
def c169 : List Block := [⟨18453,1,1599⟩,⟨74434,1,121283⟩]
def c170 : List Block := [⟨18453,1,1599⟩,⟨74698,1,22799⟩]
def c171 : List Block := [⟨18453,1,1599⟩,⟨98952,1,186828⟩]
def c172 : List Block := [⟨18453,1,1599⟩,⟨99210,1,223503⟩]
def c173 : List Block := [⟨18453,1,1599⟩,⟨99266,1,198915⟩]
def c174 : List Block := [⟨18453,1,1599⟩,⟨99272,1,211212⟩]
def c175 : List Block := [⟨18453,1,1599⟩,⟨106762,2,24783⟩]
def c176 : List Block := [⟨18453,1,1599⟩,⟨107146,1,125391⟩]
def c177 : List Block := [⟨18453,1,1599⟩,⟨107202,1,100803⟩]
def c178 : List Block := [⟨18453,1,1599⟩,⟨107208,1,113100⟩]
def c179 : List Block := [⟨18453,1,1599⟩,⟨107434,1,26943⟩]
def c180 : List Block := [⟨18453,1,1599⟩,⟨107466,1,2319⟩]
def c181 : List Block := [⟨18453,1,1599⟩,⟨107496,1,14652⟩]
def c182 : List Block := [⟨18717,1,100083⟩,⟨106560,2,110592⟩]
def c183 : List Block := [⟨18773,1,124671⟩,⟨40968,2,217100⟩,⟨66178,1,178627⟩]
def c184 : List Block := [⟨18773,1,124671⟩,⟨40968,2,217100⟩,⟨70658,1,179971⟩]
def c185 : List Block := [⟨18773,1,124671⟩,⟨98304,2,184320⟩]
def c186 : List Block := [⟨24597,1,196671⟩,⟨33416,1,22988⟩]
def c187 : List Block := [⟨24597,1,196671⟩,⟨33928,1,23372⟩]
def c188 : List Block := [⟨24597,1,196671⟩,⟨34824,2,22028⟩,⟨66498,1,219395⟩]
def c189 : List Block := [⟨24597,1,196671⟩,⟨34824,2,22028⟩,⟨70978,1,221123⟩]
def c190 : List Block := [⟨24597,1,196671⟩,⟨37920,1,24368⟩]
def c191 : List Block := [⟨24597,1,196671⟩,⟨66954,1,211855⟩]
def covers := [c160,c161,c162,c163,c164,c165,c166,c167,c168,c169,c170,c171,c172,c173,c174,c175,c176,c177,c178,c179,c180,c181,c182,c183,c184,c185,c186,c187,c188,c189,c190,c191]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[0,1,0,2,3,2,4,4,2,4,2,3,2,1,5,2,4],.dual ⟨#[0,-1,-1,-1,1,1,1,-1,-1],0⟩,.pivot 2 [(⟨2,5,true⟩,2),(⟨2,9,true⟩,3),(⟨2,10,false⟩,3)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[11,16,11,5,11,5,16,13,16,13,16,11,16,13,14,13,16],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,7),(⟨5,9,false⟩,7)],.pivot 1 [(⟨1,3,false⟩,8)],.palette #[11,16,11,5,11,5,13,13,13,13,16,11,16,13,14,13,16],.palette #[11,8,11,12,11,12,16,9,8,9,12,11,12,13,14,13,16],.palette #[0,1,0,2,3,2,4,4,1,4,2,3,2,2,5,2,4],.dual ⟨#[0,-1,-1,0,0,1,0,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,12),(⟨2,9,true⟩,13),(⟨2,10,false⟩,13)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,16),(⟨5,9,false⟩,16)],.pivot 1 [(⟨0,1,true⟩,17),(⟨1,3,false⟩,17)],.pivot 1 [(⟨1,3,false⟩,17)],.palette #[11,12,11,5,11,5,13,13,13,13,12,11,12,13,14,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,22),(⟨5,6,false⟩,22)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],196619⟩,.pivot 6 [(⟨6,8,false⟩,25),(⟨6,11,true⟩,25)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65536⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[4,16,13,16,4,5,6,16,16,6,16,6,6,13,14,6,16],.pivot 2 [(⟨2,17,true⟩,30)],.pivot 2 [(⟨2,16,false⟩,30)],.pivot 1 [(⟨1,16,true⟩,31),(⟨1,17,false⟩,32)]]
private def groups : List PartitionJobs := [(c160,[((.cut 1),0),((.cut 13),0),((.cut 3),1),(.anchor,4),(.half,5)]),(c161,[((.cut 0),6)]),(c162,[((.cut 0),0)]),(c163,[((.cut 0),9)]),(c164,[((.cut 0),10)]),(c165,[((.cut 1),0),((.cut 13),0),((.cut 3),11),(.anchor,14),(.half,5)]),(c166,[((.cut 0),5)]),(c167,[((.cut 0),15)]),(c168,[((.cut 0),5)]),(c169,[((.cut 0),5)]),(c170,[((.cut 0),9)]),(c171,[((.cut 0),15)]),(c172,[((.cut 0),9)]),(c173,[((.cut 0),5)]),(c174,[((.cut 0),15)]),(c175,[((.cut 0),18)]),(c176,[((.cut 0),9)]),(c177,[((.cut 0),5)]),(c178,[((.cut 0),15)]),(c179,[((.cut 0),0)]),(c180,[((.cut 0),19)]),(c181,[((.cut 0),20)]),(c182,[((.cut 0),21)]),(c183,[((.cut 0),17)]),(c184,[((.cut 0),23)]),(c185,[((.cut 0),1)]),(c186,[((.cut 0),15)]),(c187,[((.cut 0),15)]),(c188,[((.cut 0),24)]),(c189,[((.cut 0),26)]),(c190,[((.cut 0),27)]),(c191,[((.cut 1),28),((.cut 13),29),((.cut 3),29),(.anchor,33),(.half,27)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t160 : RejectedPartition record.model := ⟨c160,rejects _ (by decide +kernel)⟩
def t161 : RejectedPartition record.model := ⟨c161,rejects _ (by decide +kernel)⟩
def t162 : RejectedPartition record.model := ⟨c162,rejects _ (by decide +kernel)⟩
def t163 : RejectedPartition record.model := ⟨c163,rejects _ (by decide +kernel)⟩
def t164 : RejectedPartition record.model := ⟨c164,rejects _ (by decide +kernel)⟩
def t165 : RejectedPartition record.model := ⟨c165,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT160To191
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT160To191.rejects
