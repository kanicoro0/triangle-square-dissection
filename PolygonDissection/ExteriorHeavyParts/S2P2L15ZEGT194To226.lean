import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT194To226
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c194 : List Block := [⟨2069,1,1599⟩,⟨25546,1,166159⟩,⟨32768,2,163840⟩]
def c195 : List Block := [⟨2069,1,1599⟩,⟨25576,1,178492⟩,⟨32768,2,163840⟩]
def c196 : List Block := [⟨2327,1,112380⟩,⟨5128,1,3852⟩,⟨24608,2,217136⟩]
def c197 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨49800,1,186828⟩]
def c198 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨50312,1,187212⟩]
def c199 : List Block := [⟨2327,1,112380⟩,⟨8904,1,223692⟩,⟨49152,2,184320⟩]
def c200 : List Block := [⟨2327,1,112380⟩,⟨9416,1,224076⟩,⟨49152,2,184320⟩]
def c201 : List Block := [⟨2333,1,100083⟩,⟨5184,1,28416⟩,⟨57346,2,122883⟩]
def c202 : List Block := [⟨2333,1,100083⟩,⟨16384,2,20480⟩,⟨41666,1,121283⟩]
def c203 : List Block := [⟨2333,1,100083⟩,⟨16384,2,20480⟩,⟨42178,1,121667⟩]
def c204 : List Block := [⟨2333,1,100083⟩,⟨16384,2,20480⟩,⟨46146,1,122627⟩]
def c205 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨49152,2,184320⟩]
def c206 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨49800,1,186828⟩]
def c207 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨50312,1,187212⟩]
def c208 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨54280,1,188172⟩]
def c209 : List Block := [⟨2389,1,124671⟩,⟨24584,2,217100⟩,⟨33410,1,178627⟩]
def c211 : List Block := [⟨2389,1,124671⟩,⟨24584,2,217100⟩,⟨37890,1,179971⟩]
def c212 : List Block := [⟨5122,1,16131⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c213 : List Block := [⟨5122,1,16131⟩,⟨24904,2,176332⟩,⟨34837,1,165439⟩]
def c214 : List Block := [⟨5122,1,16131⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
def c215 : List Block := [⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
def c216 : List Block := [⟨5128,1,3852⟩,⟨8514,2,184515⟩,⟨18453,1,22079⟩]
def c217 : List Block := [⟨5128,1,3852⟩,⟨8514,2,184515⟩,⟨34837,1,165439⟩]
def c218 : List Block := [⟨5128,1,3852⟩,⟨8514,2,184515⟩,⟨51221,1,185919⟩]
def c219 : List Block := [⟨5128,1,3852⟩,⟨10263,1,210492⟩,⟨16672,2,119024⟩]
def c220 : List Block := [⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨16384,2,20480⟩]
def c221 : List Block := [⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨49410,2,221379⟩]
def c222 : List Block := [⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨16672,2,119024⟩]
def c223 : List Block := [⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨49410,2,221379⟩]
def c224 : List Block := [⟨5128,1,3852⟩,⟨18453,1,22079⟩,⟨41282,2,20675⟩]
def c225 : List Block := [⟨5128,1,3852⟩,⟨24898,2,164035⟩,⟨34837,1,165439⟩]
def c226 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33472,1,190912⟩]
def covers := [c194,c195,c196,c197,c198,c199,c200,c201,c202,c203,c204,c205,c206,c207,c208,c209,c211,c212,c213,c214,c215,c216,c217,c218,c219,c220,c221,c222,c223,c224,c225,c226]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,0),(⟨5,9,false⟩,0)],.pivot 1 [(⟨1,3,false⟩,1)],.palette #[11,12,11,5,11,5,13,13,13,13,12,11,12,13,13,15],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[11,11,11,15,11,5,13,10,11,12,10,11,12,13,15,15],.palette #[11,11,11,10,11,12,13,10,11,12,10,11,12,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,4],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 3 [(⟨3,9,false⟩,8),(⟨3,12,true⟩,9),(⟨3,15,true⟩,10)],.pivot 6 [(⟨3,6,false⟩,8),(⟨6,12,true⟩,10)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,3,1,1],.pivot 6 [(⟨3,6,false⟩,9),(⟨6,9,false⟩,13)],.pivot 3 [(⟨3,6,false⟩,10),(⟨3,9,false⟩,10),(⟨3,12,true⟩,13)],.pivot 2 [(⟨2,6,true⟩,11),(⟨2,9,true⟩,12),(⟨2,12,false⟩,14),(⟨2,15,false⟩,15)],.palette #[11,11,11,13,11,5,13,10,11,12,10,11,12,13,15,15],.pivot 3 [(⟨3,9,false⟩,8),(⟨3,13,false⟩,10),(⟨3,16,false⟩,9)],.pivot 6 [(⟨3,6,false⟩,8),(⟨6,13,false⟩,9)],.palette #[0,0,0,1,0,2,1,3,0,2,3,0,2,1,4,4],.pivot 6 [(⟨3,6,false⟩,10),(⟨6,9,false⟩,20)],.pivot 3 [(⟨3,6,false⟩,9),(⟨3,9,false⟩,9),(⟨3,13,false⟩,20)],.pivot 2 [(⟨2,6,true⟩,18),(⟨2,9,true⟩,19),(⟨2,13,true⟩,21),(⟨2,16,true⟩,22)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[11,13,11,15,11,5,11,10,11,12,10,11,12,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,0,2,0,3,2,0,3,1,4,4],.pivot 15 [(⟨2,15,false⟩,29),(⟨3,15,true⟩,30),(⟨9,15,true⟩,31),(⟨14,15,true⟩,32)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,34),(⟨5,6,false⟩,34)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,10,true⟩,36)],.pivot 1 [(⟨1,9,false⟩,36)],.pivot 0 [(⟨0,9,true⟩,37),(⟨0,10,false⟩,38)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.pivot 6 [(⟨6,14,true⟩,41)]]
private def groups : List PartitionJobs := [(c194,[((.cut 0),2)]),(c195,[((.cut 0),3)]),(c196,[((.cut 0),4)]),(c197,[((.cut 0),1)]),(c198,[((.cut 1),4),((.cut 13),5),((.cut 3),6),(.anchor,7),(.half,16)]),(c199,[((.cut 0),1)]),(c200,[((.cut 1),4),((.cut 13),17),((.cut 3),6),(.anchor,7),(.half,23)]),(c201,[((.cut 0),24)]),(c202,[((.cut 0),25)]),(c203,[((.cut 0),25)]),(c204,[((.cut 0),25)]),(c205,[((.cut 0),26)]),(c206,[((.cut 0),1)]),(c207,[((.cut 1),4),((.cut 13),27),((.cut 3),26),(.anchor,28),(.half,33)]),(c208,[((.cut 0),35)]),(c209,[((.cut 0),1)]),(c211,[((.cut 0),35)]),(c212,[((.cut 0),39)]),(c213,[((.cut 0),40)]),(c214,[((.cut 0),39)]),(c215,[((.cut 0),4)]),(c216,[((.cut 0),4)]),(c217,[((.cut 0),4)]),(c218,[((.cut 0),4)]),(c219,[((.cut 0),4)]),(c220,[((.cut 0),4)]),(c221,[((.cut 0),4)]),(c222,[((.cut 0),4)]),(c223,[((.cut 0),4)]),(c224,[((.cut 0),4)]),(c225,[((.cut 0),4)]),(c226,[((.cut 0),42)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t207 : RejectedPartition record.model := ⟨c207,rejects _ (by decide +kernel)⟩
def t208 : RejectedPartition record.model := ⟨c208,rejects _ (by decide +kernel)⟩
def t209 : RejectedPartition record.model := ⟨c209,rejects _ (by decide +kernel)⟩
def t211 : RejectedPartition record.model := ⟨c211,rejects _ (by decide +kernel)⟩
def t212 : RejectedPartition record.model := ⟨c212,rejects _ (by decide +kernel)⟩
def t213 : RejectedPartition record.model := ⟨c213,rejects _ (by decide +kernel)⟩
def t214 : RejectedPartition record.model := ⟨c214,rejects _ (by decide +kernel)⟩
def t215 : RejectedPartition record.model := ⟨c215,rejects _ (by decide +kernel)⟩
def t216 : RejectedPartition record.model := ⟨c216,rejects _ (by decide +kernel)⟩
def t217 : RejectedPartition record.model := ⟨c217,rejects _ (by decide +kernel)⟩
def t218 : RejectedPartition record.model := ⟨c218,rejects _ (by decide +kernel)⟩
def t219 : RejectedPartition record.model := ⟨c219,rejects _ (by decide +kernel)⟩
def t220 : RejectedPartition record.model := ⟨c220,rejects _ (by decide +kernel)⟩
def t221 : RejectedPartition record.model := ⟨c221,rejects _ (by decide +kernel)⟩
def t222 : RejectedPartition record.model := ⟨c222,rejects _ (by decide +kernel)⟩
def t223 : RejectedPartition record.model := ⟨c223,rejects _ (by decide +kernel)⟩
def t224 : RejectedPartition record.model := ⟨c224,rejects _ (by decide +kernel)⟩
def t225 : RejectedPartition record.model := ⟨c225,rejects _ (by decide +kernel)⟩
def t226 : RejectedPartition record.model := ⟨c226,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT194To226
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT194To226.rejects
