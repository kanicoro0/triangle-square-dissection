import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT98To133
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c98 : List Block := [⟨264,2,204⟩,⟨83989,1,99903⟩,⟨172738,1,100803⟩]
def c99 : List Block := [⟨264,2,204⟩,⟨83989,1,99903⟩,⟨172768,1,113136⟩]
def c100 : List Block := [⟨320,2,24768⟩,⟨648,1,2508⟩,⟨26677,1,198159⟩]
def c101 : List Block := [⟨320,2,24768⟩,⟨1154,1,15171⟩,⟨24597,1,196671⟩]
def c102 : List Block := [⟨320,2,24768⟩,⟨3594,1,13455⟩,⟨24597,1,196671⟩]
def c103 : List Block := [⟨320,2,24768⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩]
def c104 : List Block := [⟨320,2,24768⟩,⟨5128,1,3852⟩,⟨26677,1,198159⟩]
def c105 : List Block := [⟨320,2,24768⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩]
def c107 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨33928,1,23372⟩]
def c108 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨36392,1,21692⟩]
def c110 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨199818,1,212303⟩]
def c111 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨230920,1,217740⟩]
def c112 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨232616,1,220540⟩]
def c113 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨234498,1,225027⟩]
def c114 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨236554,1,223503⟩]
def c115 : List Block := [⟨320,2,24768⟩,⟨26653,1,198195⟩,⟨99488,1,121712⟩]
def c116 : List Block := [⟨320,2,24768⟩,⟨42152,1,220028⟩,⟨83989,1,99903⟩]
def c118 : List Block := [⟨320,2,24768⟩,⟨83989,1,99903⟩,⟨172682,1,125391⟩]
def c120 : List Block := [⟨642,1,14787⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩]
def c121 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨248149,1,210687⟩]
def c122 : List Block := [⟨642,1,14787⟩,⟨18717,1,1779⟩,⟨106560,2,176128⟩]
def c123 : List Block := [⟨642,1,14787⟩,⟨18717,1,1779⟩,⟨237632,2,12288⟩]
def c124 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩,⟨231752,2,210636⟩]
def c125 : List Block := [⟨642,1,14787⟩,⟨65536,2,98304⟩,⟨190813,1,112371⟩]
def c126 : List Block := [⟨642,1,14787⟩,⟨82197,1,98559⟩,⟨174152,2,112140⟩]
def c127 : List Block := [⟨642,1,14787⟩,⟨83989,1,99903⟩,⟨172360,2,110796⟩]
def c128 : List Block := [⟨648,1,2508⟩,⟨2338,2,14067⟩,⟨24597,1,196671⟩]
def c129 : List Block := [⟨648,1,2508⟩,⟨2400,2,26352⟩,⟨24597,1,196671⟩]
def c130 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨116757,1,120383⟩]
def c131 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨248149,1,210687⟩]
def c132 : List Block := [⟨648,1,2508⟩,⟨8224,2,196656⟩,⟨18711,1,14076⟩]
def c133 : List Block := [⟨648,1,2508⟩,⟨8224,2,196656⟩,⟨248087,1,222972⟩]
def covers := [c98,c99,c100,c101,c102,c103,c104,c105,c107,c108,c110,c111,c112,c113,c114,c115,c116,c118,c120,c121,c122,c123,c124,c125,c126,c127,c128,c129,c130,c131,c132,c133]
private def nodes : Array Node := #[.palette #[16,13,16,3,16,12,13,9,8,9,12,16,12,13,14,13,16,13],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨0,9,true⟩,1),(⟨1,9,false⟩,1)],.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[1,-1,1,-1,-1,1,-1,-1,1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[13,17,13,5,13,5,6,17,6,17,12,12,12,13,14,17,17,17],.palette #[4,17,4,17,4,5,6,17,6,15,17,17,15,13,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[4,17,13,17,4,5,6,17,6,15,17,17,15,13,14,15,17,17],.pivot 2 [(⟨2,17,true⟩,11)],.pivot 2 [(⟨2,16,false⟩,11)],.pivot 1 [(⟨1,16,true⟩,12),(⟨1,17,false⟩,13)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,-1,0,0,1,0,0,0,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.palette #[2,1,2,17,13,17,6,17,6,1,17,17,1,13,14,17,17,17],.pivot 4 [(⟨4,17,true⟩,18)],.pivot 4 [(⟨4,16,false⟩,18)],.pivot 3 [(⟨3,16,true⟩,19),(⟨3,17,false⟩,20)],.palette #[13,17,13,5,13,5,6,11,8,11,12,11,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],131264⟩,.palette #[13,17,13,17,13,5,6,9,8,9,12,12,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],132608⟩,.palette #[4,17,13,17,4,5,6,9,8,9,17,17,17,13,14,17,17,17],.pivot 2 [(⟨2,17,true⟩,26)],.pivot 2 [(⟨2,16,false⟩,26)],.pivot 1 [(⟨1,16,true⟩,27),(⟨1,17,false⟩,28)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,-1,1,1,1,-1,-1],0⟩,.palette #[0,1,0,0,0,2,3,4,3,1,2,0,1,0,5,4,2,1],.pivot 8 [(⟨8,11,false⟩,33),(⟨8,12,false⟩,34),(⟨8,15,true⟩,35)],.palette #[4,17,4,5,4,5,6,13,6,17,13,16,17,13,14,13,16,17],.palette #[2,17,2,13,16,13,6,13,6,17,13,16,17,13,14,13,16,17],.dual ⟨#[1,1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 0 [(⟨0,1,true⟩,38),(⟨0,10,false⟩,39),(⟨0,15,false⟩,39)],.pivot 4 [(⟨4,16,true⟩,40)],.dual ⟨#[1,-1,1,1,-1,-1,-1,1,-1],0⟩,.pivot 0 [(⟨0,1,true⟩,38),(⟨0,10,false⟩,42),(⟨0,15,false⟩,42)],.pivot 4 [(⟨4,9,true⟩,43)],.pivot 3 [(⟨3,9,false⟩,41),(⟨3,16,false⟩,44)],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,2,3,2,3,4,3,4,1,3,0,1,3,5,3,2,1],.palette #[0,1,0,2,0,2,3,4,3,1,4,0,1,4,5,4,0,1],.pivot 9 [(⟨2,9,true⟩,46),(⟨3,9,false⟩,46),(⟨4,9,true⟩,47),(⟨5,9,false⟩,48),(⟨9,16,false⟩,49)],.dual ⟨#[1,1,-1,-1,1,-1,-1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,1,-1,-1,-1,-1],0⟩,.pivot 9 [(⟨2,9,true⟩,51),(⟨3,9,false⟩,51),(⟨4,9,true⟩,52),(⟨5,9,false⟩,48),(⟨9,16,false⟩,49)],.palette #[0,1,0,2,0,2,3,4,3,1,2,0,1,2,5,4,0,1],.pivot 8 [(⟨8,11,false⟩,50),(⟨8,12,false⟩,53),(⟨8,17,false⟩,54)],.palette #[0,1,2,3,0,3,4,3,4,1,3,2,1,3,5,3,0,1],.pivot 9 [(⟨2,9,true⟩,56),(⟨3,9,false⟩,46),(⟨4,9,true⟩,47),(⟨5,9,false⟩,47),(⟨9,16,false⟩,49)],.pivot 9 [(⟨2,9,true⟩,56),(⟨3,9,false⟩,51),(⟨4,9,true⟩,52),(⟨5,9,false⟩,52),(⟨9,16,false⟩,49)],.pivot 8 [(⟨8,11,false⟩,57),(⟨8,12,false⟩,58),(⟨8,17,false⟩,54)],.pivot 0 [(⟨0,10,false⟩,55),(⟨0,15,false⟩,59)],.pivot 9 [(⟨4,9,true⟩,32),(⟨5,9,false⟩,32)]]
private def groups : List PartitionJobs := [(c98,[((.cut 0),0)]),(c99,[((.cut 0),2)]),(c100,[((.cut 0),3)]),(c101,[((.cut 0),4)]),(c102,[((.cut 0),5)]),(c103,[((.cut 0),6)]),(c104,[((.cut 0),7)]),(c105,[((.cut 0),8)]),(c107,[((.cut 0),6)]),(c108,[((.cut 0),5)]),(c110,[((.cut 1),9),((.cut 13),10),((.cut 3),10),(.anchor,14),(.half,15)]),(c111,[((.cut 0),16)]),(c112,[((.cut 1),17),((.cut 13),10),((.cut 3),10),(.anchor,21),(.half,4)]),(c113,[((.cut 0),22)]),(c114,[((.cut 1),23),((.cut 13),24),((.cut 3),25),(.anchor,29),(.half,30)]),(c115,[((.cut 1),15),((.cut 13),31),((.cut 3),32),(.anchor,6),(.half,36)]),(c116,[((.cut 1),37),((.cut 13),31),((.cut 3),10),(.anchor,45),(.half,60)]),(c118,[((.cut 0),61)]),(c120,[((.cut 0),4)]),(c121,[((.cut 0),4)]),(c122,[((.cut 0),4)]),(c123,[((.cut 0),4)]),(c124,[((.cut 0),4)]),(c125,[((.cut 0),4)]),(c126,[((.cut 0),4)]),(c127,[((.cut 0),4)]),(c128,[((.cut 0),3)]),(c129,[((.cut 0),3)]),(c130,[((.cut 0),3)]),(c131,[((.cut 0),3)]),(c132,[((.cut 0),3)]),(c133,[((.cut 0),3)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t98 : RejectedPartition record.model := ⟨c98,rejects _ (by decide +kernel)⟩
def t99 : RejectedPartition record.model := ⟨c99,rejects _ (by decide +kernel)⟩
def t100 : RejectedPartition record.model := ⟨c100,rejects _ (by decide +kernel)⟩
def t101 : RejectedPartition record.model := ⟨c101,rejects _ (by decide +kernel)⟩
def t102 : RejectedPartition record.model := ⟨c102,rejects _ (by decide +kernel)⟩
def t103 : RejectedPartition record.model := ⟨c103,rejects _ (by decide +kernel)⟩
def t104 : RejectedPartition record.model := ⟨c104,rejects _ (by decide +kernel)⟩
def t105 : RejectedPartition record.model := ⟨c105,rejects _ (by decide +kernel)⟩
def t107 : RejectedPartition record.model := ⟨c107,rejects _ (by decide +kernel)⟩
def t108 : RejectedPartition record.model := ⟨c108,rejects _ (by decide +kernel)⟩
def t110 : RejectedPartition record.model := ⟨c110,rejects _ (by decide +kernel)⟩
def t111 : RejectedPartition record.model := ⟨c111,rejects _ (by decide +kernel)⟩
def t112 : RejectedPartition record.model := ⟨c112,rejects _ (by decide +kernel)⟩
def t113 : RejectedPartition record.model := ⟨c113,rejects _ (by decide +kernel)⟩
def t114 : RejectedPartition record.model := ⟨c114,rejects _ (by decide +kernel)⟩
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
def t118 : RejectedPartition record.model := ⟨c118,rejects _ (by decide +kernel)⟩
def t120 : RejectedPartition record.model := ⟨c120,rejects _ (by decide +kernel)⟩
def t121 : RejectedPartition record.model := ⟨c121,rejects _ (by decide +kernel)⟩
def t122 : RejectedPartition record.model := ⟨c122,rejects _ (by decide +kernel)⟩
def t123 : RejectedPartition record.model := ⟨c123,rejects _ (by decide +kernel)⟩
def t124 : RejectedPartition record.model := ⟨c124,rejects _ (by decide +kernel)⟩
def t125 : RejectedPartition record.model := ⟨c125,rejects _ (by decide +kernel)⟩
def t126 : RejectedPartition record.model := ⟨c126,rejects _ (by decide +kernel)⟩
def t127 : RejectedPartition record.model := ⟨c127,rejects _ (by decide +kernel)⟩
def t128 : RejectedPartition record.model := ⟨c128,rejects _ (by decide +kernel)⟩
def t129 : RejectedPartition record.model := ⟨c129,rejects _ (by decide +kernel)⟩
def t130 : RejectedPartition record.model := ⟨c130,rejects _ (by decide +kernel)⟩
def t131 : RejectedPartition record.model := ⟨c131,rejects _ (by decide +kernel)⟩
def t132 : RejectedPartition record.model := ⟨c132,rejects _ (by decide +kernel)⟩
def t133 : RejectedPartition record.model := ⟨c133,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT98To133
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT98To133.rejects
