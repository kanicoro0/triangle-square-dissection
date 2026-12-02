import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT198To236
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c198 : List Block := [⟨936,1,2364⟩,⟨57365,1,217151⟩,⟨67586,2,112131⟩]
def c199 : List Block := [⟨936,1,2364⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
def c200 : List Block := [⟨968,1,26892⟩,⟨24597,1,196671⟩,⟨231426,2,222723⟩]
def c201 : List Block := [⟨968,1,26892⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
def c202 : List Block := [⟨1154,1,15171⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩]
def c203 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨49429,1,20735⟩]
def c204 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨248149,1,210687⟩]
def c205 : List Block := [⟨1154,1,15171⟩,⟨18717,1,1779⟩,⟨106560,2,176128⟩]
def c206 : List Block := [⟨1154,1,15171⟩,⟨18717,1,1779⟩,⟨237632,2,12288⟩]
def c207 : List Block := [⟨1154,1,15171⟩,⟨24597,1,196671⟩,⟨231752,2,210636⟩]
def c208 : List Block := [⟨1154,1,15171⟩,⟨49429,1,20735⟩,⟨65536,2,98304⟩]
def c209 : List Block := [⟨1154,1,15171⟩,⟨57629,1,217331⟩,⟨67648,2,124416⟩]
def c210 : List Block := [⟨1154,1,15171⟩,⟨65536,2,98304⟩,⟨190813,1,112371⟩]
def c211 : List Block := [⟨1154,1,15171⟩,⟨65856,2,123072⟩,⟨182293,1,185919⟩]
def c212 : List Block := [⟨1160,1,2892⟩,⟨2338,2,14067⟩,⟨24597,1,196671⟩]
def c213 : List Block := [⟨1160,1,2892⟩,⟨2400,2,26352⟩,⟨24597,1,196671⟩]
def c214 : List Block := [⟨1160,1,2892⟩,⟨8194,2,208899⟩,⟨248149,1,210687⟩]
def c215 : List Block := [⟨1160,1,2892⟩,⟨8224,2,196656⟩,⟨18711,1,14076⟩]
def c219 : List Block := [⟨1160,1,2892⟩,⟨18741,1,1743⟩,⟨65536,2,98304⟩]
def c221 : List Block := [⟨1160,1,2892⟩,⟨18773,1,26367⟩,⟨237570,2,24579⟩]
def c222 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨231714,2,222963⟩]
def c223 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨231746,2,198339⟩]
def c225 : List Block := [⟨1160,1,2892⟩,⟨57365,1,217151⟩,⟨67874,2,112371⟩]
def c226 : List Block := [⟨1160,1,2892⟩,⟨57365,1,217151⟩,⟨198978,2,218819⟩]
def c227 : List Block := [⟨1160,1,2892⟩,⟨65536,2,98304⟩,⟨190807,1,100092⟩]
def c229 : List Block := [⟨1160,1,2892⟩,⟨84309,1,124671⟩,⟨172034,2,122883⟩]
def c231 : List Block := [⟨1216,1,27456⟩,⟨8200,2,196620⟩,⟨18741,1,1743⟩]
def c232 : List Block := [⟨1216,1,27456⟩,⟨18717,1,1779⟩,⟨106498,2,188419⟩]
def c233 : List Block := [⟨1216,1,27456⟩,⟨18717,1,1779⟩,⟨237570,2,24579⟩]
def c234 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨33032,2,20684⟩]
def c235 : List Block := [⟨1216,1,27456⟩,⟨49429,1,20735⟩,⟨65536,2,98304⟩]
def c236 : List Block := [⟨1216,1,27456⟩,⟨65794,2,110787⟩,⟨182293,1,185919⟩]
def covers := [c198,c199,c200,c201,c202,c203,c204,c205,c206,c207,c208,c209,c210,c211,c212,c213,c214,c215,c219,c221,c222,c223,c225,c226,c227,c229,c231,c232,c233,c234,c235,c236]
private def nodes : Array Node := #[.palette #[13,16,13,5,13,5,17,9,9,9,17,16,17,13,14,13,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.pivot 1 [(⟨1,9,false⟩,4)],.pivot 1 [(⟨1,6,false⟩,4)],.pivot 0 [(⟨0,6,true⟩,5),(⟨0,9,true⟩,6)],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.palette #[11,13,11,10,11,12,17,10,11,12,10,11,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16384⟩,.pivot 12 [(⟨12,13,false⟩,13),(⟨12,13,true⟩,13),(⟨12,14,false⟩,4),(⟨12,14,true⟩,4),(⟨12,17,false⟩,4),(⟨12,17,true⟩,4)],.dual ⟨#[-1,-1,0,1,-1,1,1,-1,-1],0⟩,.pivot 0 [(⟨0,1,true⟩,14),(⟨0,7,false⟩,15),(⟨0,10,false⟩,15)],.pivot 2 [(⟨2,6,true⟩,16),(⟨2,9,true⟩,16)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.pivot 12 [(⟨12,13,false⟩,13),(⟨12,14,false⟩,4),(⟨12,17,false⟩,4),(⟨12,17,true⟩,4)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 4 [(⟨4,5,true⟩,19),(⟨4,7,false⟩,20),(⟨4,10,false⟩,20)],.pivot 2 [(⟨2,6,true⟩,21),(⟨2,9,true⟩,21)],.palette #[11,13,11,10,11,12,16,10,11,12,10,11,12,13,14,13,16,13],.palette #[5,17,5,3,5,5,6,6,11,17,6,11,17,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[4,17,4,3,4,17,6,6,15,17,6,17,17,13,14,15,17,17],.dual ⟨#[0,1,-1,1,-1,1,-1,-1,-1],64⟩,.pivot 16 [(⟨4,16,false⟩,28),(⟨5,16,true⟩,28)],.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],196627⟩,.pivot 0 [(⟨0,1,true⟩,29),(⟨0,16,false⟩,30),(⟨0,17,true⟩,30)],.pivot 8 [(⟨8,13,true⟩,31)],.dual ⟨#[0,0,0,0,0,0,0,0,-1],1024⟩,.palette #[4,16,4,5,4,5,6,6,16,13,6,17,13,13,14,17,16,17],.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,35),(⟨2,10,false⟩,36),(⟨2,17,false⟩,35)],.palette #[0,1,2,3,2,3,4,4,1,3,4,0,3,3,5,0,1,2],.palette #[0,1,0,2,0,2,3,3,1,4,3,0,4,4,5,0,1,0],.pivot 10 [(⟨2,10,false⟩,36),(⟨3,10,true⟩,36),(⟨4,10,false⟩,35),(⟨5,10,true⟩,38),(⟨10,17,false⟩,39)],.pivot 3 [(⟨3,5,false⟩,37),(⟨3,10,true⟩,36),(⟨3,17,true⟩,40)],.palette #[0,1,2,3,0,3,4,4,1,3,4,2,3,3,5,2,1,0],.pivot 10 [(⟨2,10,false⟩,42),(⟨3,10,true⟩,36),(⟨4,10,false⟩,35),(⟨5,10,true⟩,35),(⟨10,17,false⟩,39)],.pivot 3 [(⟨3,5,false⟩,37),(⟨3,10,true⟩,36),(⟨3,17,true⟩,43)],.pivot 0 [(⟨0,12,true⟩,41),(⟨0,15,true⟩,44)]]
private def groups : List PartitionJobs := [(c198,[((.cut 0),0)]),(c199,[((.cut 0),1)]),(c200,[((.cut 0),2)]),(c201,[((.cut 0),2)]),(c202,[((.cut 0),3)]),(c203,[((.cut 0),3)]),(c204,[((.cut 0),7)]),(c205,[((.cut 0),4)]),(c206,[((.cut 0),4)]),(c207,[((.cut 0),3)]),(c208,[((.cut 0),3)]),(c209,[((.cut 0),3)]),(c210,[((.cut 0),7)]),(c211,[((.cut 0),8)]),(c212,[((.cut 0),2)]),(c213,[((.cut 0),2)]),(c214,[((.cut 1),2),((.cut 13),2),((.cut 3),9),(.anchor,10),(.half,11)]),(c215,[((.cut 1),2),((.cut 13),2),((.cut 3),4),(.anchor,3),(.half,12)]),(c219,[((.cut 0),17)]),(c221,[((.cut 1),2),((.cut 13),2),((.cut 3),18),(.anchor,10),(.half,11)]),(c222,[((.cut 0),2)]),(c223,[((.cut 0),2)]),(c225,[((.cut 0),2)]),(c226,[((.cut 0),2)]),(c227,[((.cut 1),2),((.cut 13),2),((.cut 3),22),(.anchor,10),(.half,11)]),(c229,[((.cut 1),2),((.cut 13),2),((.cut 3),23),(.anchor,10),(.half,11)]),(c231,[((.cut 1),24),((.cut 13),18),((.cut 3),18),(.anchor,25),(.half,26)]),(c232,[((.cut 0),4)]),(c233,[((.cut 0),18)]),(c234,[((.cut 1),27),((.cut 13),4),((.cut 3),4),(.anchor,32),(.half,26)]),(c235,[((.cut 0),33)]),(c236,[((.cut 1),34),((.cut 13),18),((.cut 3),18),(.anchor,10),(.half,45)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t198 : RejectedPartition record.model := ⟨c198,rejects _ (by decide +kernel)⟩
def t199 : RejectedPartition record.model := ⟨c199,rejects _ (by decide +kernel)⟩
def t200 : RejectedPartition record.model := ⟨c200,rejects _ (by decide +kernel)⟩
def t201 : RejectedPartition record.model := ⟨c201,rejects _ (by decide +kernel)⟩
def t202 : RejectedPartition record.model := ⟨c202,rejects _ (by decide +kernel)⟩
def t203 : RejectedPartition record.model := ⟨c203,rejects _ (by decide +kernel)⟩
def t204 : RejectedPartition record.model := ⟨c204,rejects _ (by decide +kernel)⟩
def t205 : RejectedPartition record.model := ⟨c205,rejects _ (by decide +kernel)⟩
def t206 : RejectedPartition record.model := ⟨c206,rejects _ (by decide +kernel)⟩
def t207 : RejectedPartition record.model := ⟨c207,rejects _ (by decide +kernel)⟩
def t208 : RejectedPartition record.model := ⟨c208,rejects _ (by decide +kernel)⟩
def t209 : RejectedPartition record.model := ⟨c209,rejects _ (by decide +kernel)⟩
def t210 : RejectedPartition record.model := ⟨c210,rejects _ (by decide +kernel)⟩
def t211 : RejectedPartition record.model := ⟨c211,rejects _ (by decide +kernel)⟩
def t212 : RejectedPartition record.model := ⟨c212,rejects _ (by decide +kernel)⟩
def t213 : RejectedPartition record.model := ⟨c213,rejects _ (by decide +kernel)⟩
def t214 : RejectedPartition record.model := ⟨c214,rejects _ (by decide +kernel)⟩
def t215 : RejectedPartition record.model := ⟨c215,rejects _ (by decide +kernel)⟩
def t219 : RejectedPartition record.model := ⟨c219,rejects _ (by decide +kernel)⟩
def t221 : RejectedPartition record.model := ⟨c221,rejects _ (by decide +kernel)⟩
def t222 : RejectedPartition record.model := ⟨c222,rejects _ (by decide +kernel)⟩
def t223 : RejectedPartition record.model := ⟨c223,rejects _ (by decide +kernel)⟩
def t225 : RejectedPartition record.model := ⟨c225,rejects _ (by decide +kernel)⟩
def t226 : RejectedPartition record.model := ⟨c226,rejects _ (by decide +kernel)⟩
def t227 : RejectedPartition record.model := ⟨c227,rejects _ (by decide +kernel)⟩
def t229 : RejectedPartition record.model := ⟨c229,rejects _ (by decide +kernel)⟩
def t231 : RejectedPartition record.model := ⟨c231,rejects _ (by decide +kernel)⟩
def t232 : RejectedPartition record.model := ⟨c232,rejects _ (by decide +kernel)⟩
def t233 : RejectedPartition record.model := ⟨c233,rejects _ (by decide +kernel)⟩
def t234 : RejectedPartition record.model := ⟨c234,rejects _ (by decide +kernel)⟩
def t235 : RejectedPartition record.model := ⟨c235,rejects _ (by decide +kernel)⟩
def t236 : RejectedPartition record.model := ⟨c236,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT198To236
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT198To236.rejects
