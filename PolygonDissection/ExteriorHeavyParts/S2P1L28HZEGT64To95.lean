import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT64To95
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩]
def c65 : List Block := [⟨1160,1,2892⟩,⟨57365,1,217151⟩]
def c66 : List Block := [⟨1216,1,27456⟩,⟨2050,2,13827⟩,⟨24597,1,196671⟩]
def c67 : List Block := [⟨1216,1,27456⟩,⟨49429,1,119039⟩,⟨67586,2,177667⟩]
def c68 : List Block := [⟨1216,1,27456⟩,⟨106498,2,122883⟩]
def c69 : List Block := [⟨2050,2,13827⟩,⟨9416,1,224076⟩,⟨16661,1,98559⟩]
def c70 : List Block := [⟨2050,2,13827⟩,⟨16661,1,98559⟩,⟨111688,1,114444⟩]
def c71 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨67016,1,224140⟩]
def c72 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨99272,1,211212⟩]
def c73 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨103752,1,212940⟩]
def c74 : List Block := [⟨2056,2,1548⟩,⟨5410,1,114675⟩,⟨57365,1,217151⟩]
def c75 : List Block := [⟨2056,2,1548⟩,⟨13346,1,212787⟩,⟨49429,1,119039⟩]
def c76 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨111712,1,114480⟩]
def c77 : List Block := [⟨2056,2,1548⟩,⟨49429,1,119039⟩,⟨78914,1,122627⟩]
def c78 : List Block := [⟨2056,2,1548⟩,⟨57365,1,217151⟩,⟨70978,1,221123⟩]
def c79 : List Block := [⟨2112,2,26112⟩,⟨9354,1,211791⟩,⟨16661,1,98559⟩]
def c80 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨42152,1,220028⟩]
def c81 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨99752,1,220092⟩]
def c82 : List Block := [⟨5122,1,16131⟩,⟨16661,1,98559⟩]
def c83 : List Block := [⟨5122,1,16131⟩,⟨24597,1,196671⟩]
def c84 : List Block := [⟨5122,1,16131⟩,⟨41288,2,176332⟩,⟨83989,1,165439⟩]
def c85 : List Block := [⟨5122,1,16131⟩,⟨57685,1,176383⟩]
def c86 : List Block := [⟨5122,1,16131⟩,⟨117077,1,210687⟩]
def c87 : List Block := [⟨5122,1,16131⟩,⟨123221,1,12543⟩]
def c88 : List Block := [⟨5128,1,3852⟩,⟨16661,1,98559⟩]
def c89 : List Block := [⟨5128,1,3852⟩,⟨18453,1,1599⟩]
def c90 : List Block := [⟨5128,1,3852⟩,⟨18711,1,112380⟩]
def c91 : List Block := [⟨5128,1,3852⟩,⟨24597,1,196671⟩]
def c92 : List Block := [⟨5128,1,3852⟩,⟨26647,1,210492⟩]
def c93 : List Block := [⟨5128,1,3852⟩,⟨26709,1,222783⟩]
def c94 : List Block := [⟨5128,1,3852⟩,⟨49429,1,119039⟩]
def c95 : List Block := [⟨5128,1,3852⟩,⟨57365,1,217151⟩]
def covers := [c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,c90,c91,c92,c93,c94,c95]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,-1],0⟩,.pivot 16 [(⟨4,16,false⟩,3),(⟨5,16,true⟩,3)],.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],196652⟩,.pivot 3 [(⟨2,3,true⟩,4),(⟨3,16,true⟩,5),(⟨3,17,false⟩,5)],.pivot 11 [(⟨11,14,false⟩,6)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 7 [(⟨2,7,false⟩,11),(⟨3,7,true⟩,11),(⟨4,7,false⟩,12),(⟨5,7,true⟩,12)],.pivot 0 [(⟨0,12,true⟩,13),(⟨0,15,false⟩,13)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],32816⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,18),(⟨5,6,false⟩,18)],.dual ⟨#[0,-1,0,1,-1,0,1,0,-1],0⟩,.pivot 7 [(⟨7,8,true⟩,5),(⟨7,11,true⟩,5),(⟨7,14,true⟩,20)],.pivot 2 [(⟨2,16,false⟩,21),(⟨2,17,true⟩,21)],.dual ⟨#[0,-1,0,1,-1,0,1,-1,-1],0⟩,.pivot 6 [(⟨6,8,false⟩,5),(⟨6,11,true⟩,5)],.palette #[4,5,4,3,4,5,16,16,5,16,5,11,5,13,14,13,16],.palette #[4,12,4,3,4,12,16,9,12,9,12,11,12,13,14,13,16],.dual ⟨#[-1,0,1,1,-1,0,-1,-1,-1],0⟩,.pivot 6 [(⟨6,8,false⟩,27),(⟨6,11,true⟩,27)],.pivot 1 [(⟨1,5,false⟩,26),(⟨1,16,true⟩,28)],.pivot 0 [(⟨0,4,false⟩,29),(⟨0,16,false⟩,28)],.palette #[0,1,2,3,2,1,4,4,1,4,1,5,1,0,6,0,4],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.pivot 1 [(⟨1,4,true⟩,31),(⟨1,16,true⟩,32)],.dual ⟨#[-1,0,1,-1,-1,0,1,-1,-1],0⟩,.pivot 6 [(⟨0,6,true⟩,8),(⟨1,6,false⟩,8)],.palette #[15,13,15,3,15,9,13,9,15,9,12,11,12,13,14,15,13],.dual ⟨#[-1,1,0,1,-1,0,-1,-1,-1],0⟩,.pivot 6 [(⟨6,8,false⟩,37),(⟨6,11,true⟩,37)],.pivot 0 [(⟨0,14,false⟩,38),(⟨0,17,true⟩,38)],.pivot 0 [(⟨0,14,false⟩,38),(⟨0,16,false⟩,38)],.pivot 12 [(⟨12,16,true⟩,39),(⟨12,17,false⟩,40)],.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 6 [(⟨0,6,true⟩,12),(⟨1,6,false⟩,12),(⟨2,6,true⟩,42),(⟨3,6,false⟩,42)],.dual ⟨#[1,-1,1,-1,-1,1,-1,1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,1,-1,1,-1],0⟩,.pivot 6 [(⟨0,6,true⟩,44),(⟨1,6,false⟩,44),(⟨2,6,true⟩,45),(⟨3,6,false⟩,45)],.pivot 8 [(⟨8,11,false⟩,43),(⟨8,12,true⟩,46),(⟨8,17,false⟩,43)],.pivot 7 [(⟨4,7,false⟩,47),(⟨5,7,true⟩,47)],.pivot 6 [(⟨2,6,true⟩,11),(⟨3,6,false⟩,11),(⟨4,6,true⟩,12),(⟨5,6,false⟩,12)],.palette #[0,1,0,2,0,2,3,2,0,1,4,3,1,2,5,4,1],.pivot 8 [(⟨8,11,false⟩,49),(⟨8,12,false⟩,50),(⟨8,17,false⟩,49)],.palette #[2,1,2,16,13,16,6,16,16,1,16,6,1,13,14,16,16],.pivot 4 [(⟨4,17,true⟩,52)],.pivot 4 [(⟨4,16,false⟩,52)],.pivot 3 [(⟨3,16,true⟩,53),(⟨3,17,false⟩,54)],.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,10,true⟩,57)],.pivot 1 [(⟨1,9,false⟩,57)],.pivot 0 [(⟨0,9,true⟩,58),(⟨0,10,false⟩,59)],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c64,[((.cut 0),0)]),(c65,[((.cut 0),0)]),(c66,[((.cut 1),1),((.cut 13),2),((.cut 3),2),(.anchor,7),(.half,8)]),(c67,[((.cut 1),2),((.cut 13),2),((.cut 3),9),(.anchor,10),(.half,14)]),(c68,[((.cut 0),15)]),(c69,[((.cut 1),0),((.cut 13),2),((.cut 3),16),(.anchor,17),(.half,8)]),(c70,[((.cut 0),19)]),(c71,[((.cut 0),22)]),(c72,[((.cut 0),23)]),(c73,[((.cut 0),24)]),(c74,[((.cut 1),25),((.cut 13),30),((.cut 3),26),(.anchor,33),(.half,0)]),(c75,[((.cut 0),34)]),(c76,[((.cut 0),35)]),(c77,[((.cut 0),36)]),(c78,[((.cut 0),41)]),(c79,[((.cut 0),48)]),(c80,[((.cut 0),51)]),(c81,[((.cut 1),1),((.cut 13),9),((.cut 3),9),(.anchor,55),(.half,8)]),(c82,[((.cut 0),8)]),(c83,[((.cut 0),8)]),(c84,[((.cut 0),56)]),(c85,[((.cut 0),8)]),(c86,[((.cut 0),60)]),(c87,[((.cut 0),8)]),(c88,[((.cut 0),0)]),(c89,[((.cut 0),61)]),(c90,[((.cut 0),61)]),(c91,[((.cut 0),0)]),(c92,[((.cut 0),61)]),(c93,[((.cut 0),61)]),(c94,[((.cut 0),0)]),(c95,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t72 : RejectedPartition record.model := ⟨c72,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
def t74 : RejectedPartition record.model := ⟨c74,rejects _ (by decide +kernel)⟩
def t75 : RejectedPartition record.model := ⟨c75,rejects _ (by decide +kernel)⟩
def t76 : RejectedPartition record.model := ⟨c76,rejects _ (by decide +kernel)⟩
def t77 : RejectedPartition record.model := ⟨c77,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t79 : RejectedPartition record.model := ⟨c79,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT64To95
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT64To95.rejects
