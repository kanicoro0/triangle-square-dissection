import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT240To272
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c240 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨209986,1,114435⟩]
def c241 : List Block := [⟨16661,1,98559⟩,⟨32768,2,12288⟩,⟨212042,1,112911⟩]
def c242 : List Block := [⟨16661,1,98559⟩,⟨33410,1,14787⟩,⟨206920,2,112140⟩]
def c243 : List Block := [⟨16661,1,98559⟩,⟨34818,2,13827⟩,⟨132288,1,191296⟩]
def c244 : List Block := [⟨16661,1,98559⟩,⟨34818,2,13827⟩,⟨204864,2,110592⟩]
def c245 : List Block := [⟨16661,1,98559⟩,⟨34818,2,13827⟩,⟨205512,1,113100⟩]
def c246 : List Block := [⟨16661,1,98559⟩,⟨34818,2,13827⟩,⟨209992,1,114444⟩]
def c247 : List Block := [⟨18453,1,1599⟩,⟨38154,1,114639⟩,⟨131776,1,190912⟩]
def c248 : List Block := [⟨18453,1,1599⟩,⟨46090,1,212751⟩,⟨131776,1,190912⟩]
def c250 : List Block := [⟨18711,1,100092⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩]
def c251 : List Block := [⟨18711,1,100092⟩,⟨32768,2,12288⟩,⟨204864,2,110592⟩]
def c252 : List Block := [⟨18711,1,100092⟩,⟨32768,2,12288⟩,⟨205512,1,113100⟩]
def c253 : List Block := [⟨18711,1,100092⟩,⟨32768,2,12288⟩,⟨206024,1,113484⟩]
def c254 : List Block := [⟨18711,1,100092⟩,⟨32768,2,12288⟩,⟨209992,1,114444⟩]
def c255 : List Block := [⟨18773,1,124671⟩,⟨40962,2,208899⟩,⟨196608,2,184320⟩]
def c256 : List Block := [⟨18773,1,124671⟩,⟨40962,2,208899⟩,⟨197256,1,186828⟩]
def c257 : List Block := [⟨18773,1,124671⟩,⟨40962,2,208899⟩,⟨197768,1,187212⟩]
def c258 : List Block := [⟨18773,1,124671⟩,⟨40962,2,208899⟩,⟨201736,1,188172⟩]
def c259 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩]
def c260 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨68802,1,15683⟩]
def c261 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨132490,1,199567⟩]
def c262 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨134954,1,197759⟩]
def c263 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨197570,1,211203⟩]
def c264 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨198466,1,209475⟩]
def c265 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨199626,1,212751⟩]
def c266 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨200138,1,212367⟩]
def c267 : List Block := [⟨24597,1,196671⟩,⟨33410,1,14787⟩,⟨198984,2,210636⟩]
def c268 : List Block := [⟨24597,1,196671⟩,⟨33922,1,15171⟩,⟨198984,2,210636⟩]
def c269 : List Block := [⟨24597,1,196671⟩,⟨34818,2,13827⟩,⟨132552,1,224140⟩]
def c270 : List Block := [⟨24597,1,196671⟩,⟨34818,2,13827⟩,⟨196928,2,209088⟩]
def c271 : List Block := [⟨24597,1,196671⟩,⟨34818,2,13827⟩,⟨197576,1,211212⟩]
def c272 : List Block := [⟨24597,1,196671⟩,⟨34818,2,13827⟩,⟨202056,1,212940⟩]
def covers := [c240,c241,c242,c243,c244,c245,c246,c247,c248,c250,c251,c252,c253,c254,c255,c256,c257,c258,c259,c260,c261,c262,c263,c264,c265,c266,c267,c268,c269,c270,c271,c272]
private def nodes : Array Node := #[.palette #[8,13,8,11,8,11,13,11,8,11,12,11,12,13,14,15,13,13],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,1,0,0,0,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,5),(⟨5,6,false⟩,5)],.palette #[4,3,4,3,4,5,17,17,15,17,15,11,15,13,14,15,13,17],.palette #[4,3,4,3,4,5,17,9,12,9,12,11,12,13,14,12,13,17],.palette #[11,12,11,12,11,5,17,9,12,9,12,11,12,13,14,12,13,17],.palette #[0,1,2,1,0,3,4,4,1,4,1,2,1,5,6,1,5,4],.dual ⟨#[-1,-1,0,-1,1,1,1,-1,-1],0⟩,.pivot 0 [(⟨0,3,true⟩,10),(⟨0,9,true⟩,11),(⟨0,10,false⟩,11)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[4,3,4,3,4,5,17,17,16,17,13,11,13,13,14,13,16,17],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[0,1,2,1,0,3,4,4,5,4,1,2,1,1,6,1,5,4],.dual ⟨#[-1,-1,0,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,16),(⟨0,9,true⟩,17),(⟨0,10,false⟩,17)],.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,20),(⟨5,9,false⟩,20)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[11,13,11,17,11,5,11,10,11,12,10,11,12,13,14,13,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,0,2,0,3,2,0,3,1,4,1,5,5],.pivot 15 [(⟨2,15,false⟩,25),(⟨3,15,true⟩,26),(⟨9,15,true⟩,27),(⟨14,15,true⟩,28)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],1024⟩,.dual ⟨#[0,0,0,0,0,0,-1,-1,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,-1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.pivot 7 [(⟨7,8,false⟩,33),(⟨7,14,false⟩,34),(⟨7,14,true⟩,34),(⟨7,15,true⟩,19)],.pivot 0 [(⟨0,16,false⟩,35),(⟨0,17,true⟩,35)],.pivot 3 [(⟨2,3,true⟩,36),(⟨3,5,false⟩,36)],.dual ⟨#[0,0,0,0,-1,1,-1,-1,0],0⟩,.pivot 9 [(⟨8,9,true⟩,38),(⟨9,11,false⟩,38)],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],196619⟩,.pivot 7 [(⟨7,8,true⟩,40),(⟨7,10,false⟩,1),(⟨7,11,true⟩,40)],.pivot 16 [(⟨0,16,false⟩,41),(⟨2,16,false⟩,41)],.dual ⟨#[1,-1,0,1,-1,1,-1,-1,-1],65536⟩,.pivot 7 [(⟨7,8,true⟩,43),(⟨7,10,false⟩,1),(⟨7,11,true⟩,43)],.palette #[4,17,13,17,4,5,17,17,17,12,17,17,12,13,14,15,17,17],.pivot 2 [(⟨0,2,false⟩,44),(⟨2,17,true⟩,45)],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],65536⟩,.pivot 7 [(⟨7,8,true⟩,47),(⟨7,10,false⟩,1),(⟨7,11,true⟩,47)],.pivot 2 [(⟨0,2,false⟩,48),(⟨2,16,false⟩,45)],.pivot 1 [(⟨1,3,false⟩,42),(⟨1,16,true⟩,46),(⟨1,17,false⟩,49)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],196652⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,-1],0⟩,.pivot 7 [(⟨7,8,true⟩,51),(⟨7,11,true⟩,51),(⟨7,14,true⟩,52)],.pivot 2 [(⟨2,16,false⟩,53),(⟨2,17,true⟩,53)],.pivot 6 [(⟨6,8,false⟩,51),(⟨6,11,true⟩,51)]]
private def groups : List PartitionJobs := [(c240,[((.cut 0),0)]),(c241,[((.cut 0),1)]),(c242,[((.cut 0),2)]),(c243,[((.cut 0),3)]),(c244,[((.cut 0),4)]),(c245,[((.cut 0),1)]),(c246,[((.cut 0),6)]),(c247,[((.cut 1),7),((.cut 13),8),((.cut 3),9),(.anchor,12),(.half,13)]),(c248,[((.cut 1),14),((.cut 13),15),((.cut 3),15),(.anchor,18),(.half,13)]),(c250,[((.cut 0),19)]),(c251,[((.cut 0),4)]),(c252,[((.cut 0),1)]),(c253,[((.cut 0),1)]),(c254,[((.cut 0),1)]),(c255,[((.cut 0),15)]),(c256,[((.cut 0),21)]),(c257,[((.cut 1),22),((.cut 13),23),((.cut 3),15),(.anchor,24),(.half,29)]),(c258,[((.cut 0),6)]),(c259,[((.cut 0),19)]),(c260,[((.cut 0),30)]),(c261,[((.cut 0),31)]),(c262,[((.cut 0),32)]),(c263,[((.cut 0),1)]),(c264,[((.cut 0),37)]),(c265,[((.cut 0),39)]),(c266,[((.cut 0),50)]),(c267,[((.cut 0),2)]),(c268,[((.cut 0),2)]),(c269,[((.cut 0),54)]),(c270,[((.cut 0),1)]),(c271,[((.cut 0),1)]),(c272,[((.cut 0),55)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t240 : RejectedPartition record.model := ⟨c240,rejects _ (by decide +kernel)⟩
def t241 : RejectedPartition record.model := ⟨c241,rejects _ (by decide +kernel)⟩
def t242 : RejectedPartition record.model := ⟨c242,rejects _ (by decide +kernel)⟩
def t243 : RejectedPartition record.model := ⟨c243,rejects _ (by decide +kernel)⟩
def t244 : RejectedPartition record.model := ⟨c244,rejects _ (by decide +kernel)⟩
def t245 : RejectedPartition record.model := ⟨c245,rejects _ (by decide +kernel)⟩
def t246 : RejectedPartition record.model := ⟨c246,rejects _ (by decide +kernel)⟩
def t247 : RejectedPartition record.model := ⟨c247,rejects _ (by decide +kernel)⟩
def t248 : RejectedPartition record.model := ⟨c248,rejects _ (by decide +kernel)⟩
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
def t267 : RejectedPartition record.model := ⟨c267,rejects _ (by decide +kernel)⟩
def t268 : RejectedPartition record.model := ⟨c268,rejects _ (by decide +kernel)⟩
def t269 : RejectedPartition record.model := ⟨c269,rejects _ (by decide +kernel)⟩
def t270 : RejectedPartition record.model := ⟨c270,rejects _ (by decide +kernel)⟩
def t271 : RejectedPartition record.model := ⟨c271,rejects _ (by decide +kernel)⟩
def t272 : RejectedPartition record.model := ⟨c272,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT240To272
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT240To272.rejects
