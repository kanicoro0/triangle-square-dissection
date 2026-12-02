import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT175To206
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c175 : List Block := [⟨5122,1,3843⟩,⟨10312,2,222732⟩,⟨49429,1,110847⟩]
def c176 : List Block := [⟨5122,1,3843⟩,⟨16661,1,98559⟩,⟨237576,2,122892⟩]
def c177 : List Block := [⟨5122,1,3843⟩,⟨18453,1,1599⟩,⟨131776,1,190912⟩]
def c178 : List Block := [⟨5122,1,3843⟩,⟨24597,1,196671⟩,⟨229640,2,221388⟩]
def c179 : List Block := [⟨5122,1,3843⟩,⟨24597,1,196671⟩,⟨231720,2,222972⟩]
def c180 : List Block := [⟨5122,1,3843⟩,⟨33032,2,110796⟩,⟨90133,1,217151⟩]
def c181 : List Block := [⟨5122,1,3843⟩,⟨33032,2,110796⟩,⟨92213,1,218639⟩]
def c182 : List Block := [⟨5122,1,3843⟩,⟨35112,2,112380⟩,⟨90133,1,217151⟩]
def c183 : List Block := [⟨5122,1,3843⟩,⟨40968,2,208908⟩,⟨82197,1,119039⟩]
def c184 : List Block := [⟨5122,1,3843⟩,⟨43048,2,210492⟩,⟨82197,1,119039⟩]
def c185 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨133184,2,189952⟩]
def c186 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨196608,2,184320⟩]
def c187 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨198664,2,185868⟩]
def c188 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨204864,2,110592⟩]
def c189 : List Block := [⟨5122,1,3843⟩,⟨57365,1,208959⟩,⟨133184,2,189952⟩]
def c190 : List Block := [⟨5184,1,28416⟩,⟨8194,2,196611⟩,⟨248093,1,222963⟩]
def c191 : List Block := [⟨5184,1,28416⟩,⟨16661,1,98559⟩,⟨237570,2,122883⟩]
def c192 : List Block := [⟨5184,1,28416⟩,⟨18711,1,100092⟩,⟨237576,2,122892⟩]
def c193 : List Block := [⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨229634,2,221379⟩]
def c194 : List Block := [⟨7178,1,2319⟩,⟨8256,2,221184⟩,⟨49429,1,110847⟩]
def c195 : List Block := [⟨7178,1,2319⟩,⟨16661,1,98559⟩,⟨237600,2,122928⟩]
def c196 : List Block := [⟨7178,1,2319⟩,⟨24597,1,196671⟩,⟨229664,2,221424⟩]
def c197 : List Block := [⟨7178,1,2319⟩,⟨33056,2,110832⟩,⟨90133,1,217151⟩]
def c198 : List Block := [⟨7178,1,2319⟩,⟨40992,2,208944⟩,⟨82197,1,119039⟩]
def c199 : List Block := [⟨7178,1,2319⟩,⟨49429,1,110847⟩,⟨196608,2,184320⟩]
def c200 : List Block := [⟨7178,1,2319⟩,⟨49429,1,110847⟩,⟨204864,2,110592⟩]
def c201 : List Block := [⟨7234,1,26883⟩,⟨16661,1,98559⟩,⟨237576,2,122892⟩]
def c202 : List Block := [⟨7234,1,26883⟩,⟨24597,1,196671⟩,⟨229640,2,221388⟩]
def c203 : List Block := [⟨8194,2,196611⟩,⟨32768,2,12288⟩,⟨215381,1,210687⟩]
def c204 : List Block := [⟨8194,2,196611⟩,⟨33416,1,14796⟩,⟨215381,1,210687⟩]
def c205 : List Block := [⟨8194,2,196611⟩,⟨33928,1,15180⟩,⟨215381,1,210687⟩]
def c206 : List Block := [⟨8194,2,196611⟩,⟨37896,1,16140⟩,⟨215381,1,210687⟩]
def covers := [c175,c176,c177,c178,c179,c180,c181,c182,c183,c184,c185,c186,c187,c188,c189,c190,c191,c192,c193,c194,c195,c196,c197,c198,c199,c200,c201,c202,c203,c204,c205,c206]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,3),(⟨5,6,false⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8195⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16576⟩,.palette #[15,3,15,3,15,17,13,17,15,17,12,12,12,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[13,3,13,3,13,17,6,6,17,6,12,12,12,13,14,17,17,17],.palette #[13,3,13,3,13,15,17,17,15,17,12,12,12,13,14,15,13,17],.palette #[16,3,16,3,16,13,17,17,16,17,12,12,12,13,14,13,16,17],.palette #[15,3,15,3,15,13,13,13,15,13,12,12,12,13,14,15,17,17],.palette #[8,3,8,3,8,9,13,9,8,9,12,12,12,13,14,8,13,13],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,16),(⟨5,9,false⟩,16)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[17,13,17,15,17,5,17,10,17,12,10,17,12,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 12 [(⟨2,12,true⟩,22),(⟨3,12,false⟩,23),(⟨6,12,false⟩,24),(⟨9,12,false⟩,24)]]
private def groups : List PartitionJobs := [(c175,[((.cut 0),0)]),(c176,[((.cut 0),1)]),(c177,[((.cut 0),2)]),(c178,[((.cut 0),1)]),(c179,[((.cut 0),0)]),(c180,[((.cut 0),1)]),(c181,[((.cut 0),2)]),(c182,[((.cut 0),0)]),(c183,[((.cut 0),1)]),(c184,[((.cut 0),0)]),(c185,[((.cut 0),0)]),(c186,[((.cut 0),1)]),(c187,[((.cut 0),0)]),(c188,[((.cut 0),1)]),(c189,[((.cut 0),0)]),(c190,[((.cut 0),4)]),(c191,[((.cut 0),5)]),(c192,[((.cut 0),6)]),(c193,[((.cut 0),7)]),(c194,[((.cut 0),8)]),(c195,[((.cut 0),9)]),(c196,[((.cut 0),10)]),(c197,[((.cut 0),11)]),(c198,[((.cut 0),12)]),(c199,[((.cut 0),13)]),(c200,[((.cut 0),14)]),(c201,[((.cut 0),0)]),(c202,[((.cut 0),0)]),(c203,[((.cut 0),15)]),(c204,[((.cut 0),17)]),(c205,[((.cut 1),18),((.cut 13),19),((.cut 3),20),(.anchor,21),(.half,25)]),(c206,[((.cut 0),4)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t198 : RejectedPartition record.model := ⟨c198,rejects _ (by decide +kernel)⟩
def t199 : RejectedPartition record.model := ⟨c199,rejects _ (by decide +kernel)⟩
def t200 : RejectedPartition record.model := ⟨c200,rejects _ (by decide +kernel)⟩
def t201 : RejectedPartition record.model := ⟨c201,rejects _ (by decide +kernel)⟩
def t202 : RejectedPartition record.model := ⟨c202,rejects _ (by decide +kernel)⟩
def t203 : RejectedPartition record.model := ⟨c203,rejects _ (by decide +kernel)⟩
def t204 : RejectedPartition record.model := ⟨c204,rejects _ (by decide +kernel)⟩
def t205 : RejectedPartition record.model := ⟨c205,rejects _ (by decide +kernel)⟩
def t206 : RejectedPartition record.model := ⟨c206,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT175To206
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT175To206.rejects
