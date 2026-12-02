import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT237To269
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c237 : List Block := [⟨1216,1,27456⟩,⟨84253,1,100083⟩,⟨172034,2,122883⟩]
def c238 : List Block := [⟨1474,1,23427⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
def c239 : List Block := [⟨1802,1,12879⟩,⟨8224,2,196656⟩,⟨51221,1,22079⟩]
def c240 : List Block := [⟨1802,1,12879⟩,⟨51221,1,22079⟩,⟨65536,2,98304⟩]
def c241 : List Block := [⟨1864,1,25164⟩,⟨24597,1,196671⟩,⟨34848,2,22064⟩]
def c242 : List Block := [⟨1864,1,25164⟩,⟨51221,1,22079⟩,⟨65536,2,98304⟩]
def c243 : List Block := [⟨2314,2,14031⟩,⟨24597,1,196671⟩,⟨198176,1,197296⟩]
def c244 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨34306,1,25219⟩]
def c245 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨198146,1,209539⟩]
def c246 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨230018,1,223683⟩]
def c247 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨230530,1,224067⟩]
def c248 : List Block := [⟨2344,2,1788⟩,⟨57365,1,217151⟩,⟨66178,1,113091⟩]
def c249 : List Block := [⟨2344,2,1788⟩,⟨57365,1,217151⟩,⟨66690,1,113475⟩]
def c250 : List Block := [⟨2376,2,26316⟩,⟨24597,1,196671⟩,⟨198176,1,197296⟩]
def c251 : List Block := [⟨2728,1,4092⟩,⟨16661,1,255⟩,⟨70720,1,126720⟩]
def c252 : List Block := [⟨2728,1,4092⟩,⟨57365,1,217151⟩,⟨65856,2,123072⟩]
def c253 : List Block := [⟨3914,1,21583⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
def c254 : List Block := [⟨8194,2,208899⟩,⟨16661,1,255⟩,⟨234560,1,212736⟩]
def c255 : List Block := [⟨8194,2,208899⟩,⟨18717,1,1779⟩,⟨34368,1,12928⟩]
def c256 : List Block := [⟨8194,2,208899⟩,⟨18717,1,1779⟩,⟨66240,1,125376⟩]
def c257 : List Block := [⟨8194,2,208899⟩,⟨18717,1,1779⟩,⟨66752,1,125760⟩]
def c258 : List Block := [⟨8194,2,208899⟩,⟨18717,1,1779⟩,⟨230080,1,211392⟩]
def c259 : List Block := [⟨8194,2,208899⟩,⟨18717,1,1779⟩,⟨230592,1,211776⟩]
def c260 : List Block := [⟨8194,2,208899⟩,⟨66240,1,125376⟩,⟨182293,1,185919⟩]
def c261 : List Block := [⟨8194,2,208899⟩,⟨66240,1,125376⟩,⟨182557,1,186099⟩]
def c262 : List Block := [⟨8194,2,208899⟩,⟨66504,1,125196⟩,⟨182293,1,185919⟩]
def c263 : List Block := [⟨8194,2,208899⟩,⟨66752,1,125760⟩,⟨182557,1,186099⟩]
def c264 : List Block := [⟨8194,2,208899⟩,⟨84309,1,124671⟩,⟨163840,2,184320⟩]
def c265 : List Block := [⟨8194,2,208899⟩,⟨84309,1,124671⟩,⟨164488,1,186828⟩]
def c266 : List Block := [⟨8194,2,208899⟩,⟨84309,1,124671⟩,⟨165000,1,187212⟩]
def c268 : List Block := [⟨8200,2,196620⟩,⟨18711,1,14076⟩,⟨198176,1,197296⟩]
def c269 : List Block := [⟨8200,2,196620⟩,⟨18741,1,1743⟩,⟨34368,1,12928⟩]
def covers := [c237,c238,c239,c240,c241,c242,c243,c244,c245,c246,c247,c248,c249,c250,c251,c252,c253,c254,c255,c256,c257,c258,c259,c260,c261,c262,c263,c264,c265,c266,c268,c269]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[4,3,4,3,4,5,17,17,3,3,3,15,17,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],2048⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,-1,0,-1],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,1,0,0,0,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[13,17,13,5,13,5,6,17,8,17,6,11,6,13,14,17,17,17],.palette #[13,17,13,3,13,5,6,17,11,6,17,11,6,13,14,17,17,17],.palette #[13,17,13,5,13,5,6,10,11,12,10,11,12,13,14,17,17,17],.dual ⟨#[1,0,0,0,-1,0,-1,-1,1],0⟩,.pivot 8 [(⟨8,11,false⟩,13),(⟨8,13,false⟩,14),(⟨8,14,true⟩,14)],.pivot 0 [(⟨0,16,false⟩,15),(⟨0,17,true⟩,15)],.pivot 3 [(⟨2,3,true⟩,12),(⟨3,5,false⟩,16)],.palette #[13,16,13,5,13,5,17,16,8,16,17,11,17,13,14,13,16,17],.palette #[0,1,2,1,0,3,4,1,5,1,4,1,4,2,6,2,1,4],.dual ⟨#[0,0,0,0,0,0,0,0,0],2⟩,.pivot 0 [(⟨0,3,true⟩,19),(⟨0,16,false⟩,20)],.palette #[8,13,8,11,8,11,16,11,8,11,12,11,12,13,14,13,16,13],.palette #[13,17,13,5,13,5,16,11,8,11,12,11,12,13,14,13,16,17],.dual ⟨#[-1,1,-1,0,0,0,1,0,-1],0⟩,.pivot 16 [(⟨4,16,false⟩,24),(⟨5,16,true⟩,24)],.pivot 1 [(⟨1,3,false⟩,25)],.palette #[8,13,8,11,8,11,17,11,8,11,12,11,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.palette #[4,13,4,4,4,5,16,16,11,17,16,11,17,13,14,17,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,-1,-1,0,1,-1,-1],0⟩,.palette #[11,13,11,11,11,12,17,10,11,12,10,11,12,13,14,17,17,17],.palette #[17,13,17,12,17,12,16,9,12,9,12,17,12,13,14,17,16,17],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,35),(⟨5,9,false⟩,35)],.pivot 6 [(⟨6,14,true⟩,36),(⟨6,15,false⟩,36)],.palette #[17,13,17,16,17,12,16,9,9,9,12,17,12,13,14,17,16,17],.palette #[4,13,4,4,4,5,16,16,17,12,16,17,12,13,14,17,16,17],.palette #[17,13,17,17,17,5,16,10,11,12,10,11,12,13,14,17,16,17],.palette #[0,1,0,0,0,2,3,4,0,2,4,0,2,1,5,0,3,0],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.pivot 6 [(⟨6,9,false⟩,41),(⟨6,14,true⟩,42),(⟨6,15,false⟩,42)],.palette #[16,13,16,17,16,5,16,10,11,12,10,11,12,13,14,17,16,17],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,0,2,0,3,2,0,3,1,4,5,0,5],.pivot 15 [(⟨2,15,false⟩,45),(⟨3,15,true⟩,46),(⟨6,15,true⟩,47),(⟨9,15,true⟩,47),(⟨14,15,true⟩,48)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩]
private def groups : List PartitionJobs := [(c237,[((.cut 0),0)]),(c238,[((.cut 0),1)]),(c239,[((.cut 1),2),((.cut 13),3),((.cut 3),4),(.anchor,5),(.half,6)]),(c240,[((.cut 0),7)]),(c241,[((.cut 0),8)]),(c242,[((.cut 0),7)]),(c243,[((.cut 0),9)]),(c244,[((.cut 0),1)]),(c245,[((.cut 0),10)]),(c246,[((.cut 0),11)]),(c247,[((.cut 0),17)]),(c248,[((.cut 0),18)]),(c249,[((.cut 0),21)]),(c250,[((.cut 0),9)]),(c251,[((.cut 0),22)]),(c252,[((.cut 0),23)]),(c253,[((.cut 0),26)]),(c254,[((.cut 0),27)]),(c255,[((.cut 0),28)]),(c256,[((.cut 0),29)]),(c257,[((.cut 1),30),((.cut 13),4),((.cut 3),4),(.anchor,31),(.half,1)]),(c258,[((.cut 0),32)]),(c259,[((.cut 0),33)]),(c260,[((.cut 0),34)]),(c261,[((.cut 0),37)]),(c262,[((.cut 0),38)]),(c263,[((.cut 1),39),((.cut 13),40),((.cut 3),4),(.anchor,8),(.half,43)]),(c264,[((.cut 0),4)]),(c265,[((.cut 0),36)]),(c266,[((.cut 1),8),((.cut 13),44),((.cut 3),4),(.anchor,5),(.half,49)]),(c268,[((.cut 1),50),((.cut 13),6),((.cut 3),4),(.anchor,1),(.half,31)]),(c269,[((.cut 0),28)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t237 : RejectedPartition record.model := ⟨c237,rejects _ (by decide +kernel)⟩
def t238 : RejectedPartition record.model := ⟨c238,rejects _ (by decide +kernel)⟩
def t239 : RejectedPartition record.model := ⟨c239,rejects _ (by decide +kernel)⟩
def t240 : RejectedPartition record.model := ⟨c240,rejects _ (by decide +kernel)⟩
def t241 : RejectedPartition record.model := ⟨c241,rejects _ (by decide +kernel)⟩
def t242 : RejectedPartition record.model := ⟨c242,rejects _ (by decide +kernel)⟩
def t243 : RejectedPartition record.model := ⟨c243,rejects _ (by decide +kernel)⟩
def t244 : RejectedPartition record.model := ⟨c244,rejects _ (by decide +kernel)⟩
def t245 : RejectedPartition record.model := ⟨c245,rejects _ (by decide +kernel)⟩
def t246 : RejectedPartition record.model := ⟨c246,rejects _ (by decide +kernel)⟩
def t247 : RejectedPartition record.model := ⟨c247,rejects _ (by decide +kernel)⟩
def t248 : RejectedPartition record.model := ⟨c248,rejects _ (by decide +kernel)⟩
def t249 : RejectedPartition record.model := ⟨c249,rejects _ (by decide +kernel)⟩
def t250 : RejectedPartition record.model := ⟨c250,rejects _ (by decide +kernel)⟩
def t251 : RejectedPartition record.model := ⟨c251,rejects _ (by decide +kernel)⟩
def t252 : RejectedPartition record.model := ⟨c252,rejects _ (by decide +kernel)⟩
def t253 : RejectedPartition record.model := ⟨c253,rejects _ (by decide +kernel)⟩
def t254 : RejectedPartition record.model := ⟨c254,rejects _ (by decide +kernel)⟩
def t255 : RejectedPartition record.model := ⟨c255,rejects _ (by decide +kernel)⟩
def t256 : RejectedPartition record.model := ⟨c256,rejects _ (by decide +kernel)⟩
def t257 : RejectedPartition record.model := ⟨c257,rejects _ (by decide +kernel)⟩
def t258 : RejectedPartition record.model := ⟨c258,rejects _ (by decide +kernel)⟩
def t259 : RejectedPartition record.model := ⟨c259,rejects _ (by decide +kernel)⟩
def t260 : RejectedPartition record.model := ⟨c260,rejects _ (by decide +kernel)⟩
def t261 : RejectedPartition record.model := ⟨c261,rejects _ (by decide +kernel)⟩
def t262 : RejectedPartition record.model := ⟨c262,rejects _ (by decide +kernel)⟩
def t263 : RejectedPartition record.model := ⟨c263,rejects _ (by decide +kernel)⟩
def t264 : RejectedPartition record.model := ⟨c264,rejects _ (by decide +kernel)⟩
def t265 : RejectedPartition record.model := ⟨c265,rejects _ (by decide +kernel)⟩
def t266 : RejectedPartition record.model := ⟨c266,rejects _ (by decide +kernel)⟩
def t268 : RejectedPartition record.model := ⟨c268,rejects _ (by decide +kernel)⟩
def t269 : RejectedPartition record.model := ⟨c269,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT237To269
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT237To269.rejects
