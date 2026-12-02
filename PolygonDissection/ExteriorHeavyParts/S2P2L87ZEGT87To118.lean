import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT87To118
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c87 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨107466,1,112911⟩]
def c88 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨66752,1,191296⟩]
def c89 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨106560,2,110592⟩]
def c90 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨107208,1,113100⟩]
def c91 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨111688,1,114444⟩]
def c92 : List Block := [⟨2069,1,99903⟩,⟨17026,1,14787⟩,⟨106824,2,110796⟩]
def c93 : List Block := [⟨2327,1,100092⟩,⟨5184,1,28416⟩,⟨122888,2,122892⟩]
def c94 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩]
def c95 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨106560,2,110592⟩]
def c96 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨107208,1,113100⟩]
def c97 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨107720,1,113484⟩]
def c98 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨111688,1,114444⟩]
def c99 : List Block := [⟨2389,1,124671⟩,⟨24578,2,208899⟩,⟨98304,2,184320⟩]
def c100 : List Block := [⟨2389,1,124671⟩,⟨24578,2,208899⟩,⟨98952,1,186828⟩]
def c101 : List Block := [⟨2389,1,124671⟩,⟨24578,2,208899⟩,⟨99464,1,187212⟩]
def c102 : List Block := [⟨2389,1,124671⟩,⟨24578,2,208899⟩,⟨103432,1,188172⟩]
def c103 : List Block := [⟨5122,1,3843⟩,⟨18453,1,112191⟩,⟨41256,2,217340⟩]
def c104 : List Block := [⟨5184,1,28416⟩,⟨8194,2,196611⟩,⟨117021,1,222963⟩]
def c105 : List Block := [⟨8194,2,196611⟩,⟨16384,2,12288⟩,⟨100693,1,210687⟩]
def c106 : List Block := [⟨8194,2,196611⟩,⟨17032,1,14796⟩,⟨100693,1,210687⟩]
def c107 : List Block := [⟨8194,2,196611⟩,⟨17544,1,15180⟩,⟨100693,1,210687⟩]
def c108 : List Block := [⟨8194,2,196611⟩,⟨21512,1,16140⟩,⟨100693,1,210687⟩]
def c109 : List Block := [⟨8256,2,221184⟩,⟨18453,1,112191⟩,⟨98946,1,186819⟩]
def c110 : List Block := [⟨8256,2,221184⟩,⟨18453,1,112191⟩,⟨99210,1,186639⟩]
def c111 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨98952,1,186828⟩]
def c112 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨99464,1,187212⟩]
def c113 : List Block := [⟨8514,2,221379⟩,⟨17544,1,15180⟩,⟨34837,1,120383⟩]
def c114 : List Block := [⟨8514,2,221379⟩,⟨18453,1,112191⟩,⟨66696,1,166732⟩]
def c115 : List Block := [⟨8514,2,221379⟩,⟨18453,1,112191⟩,⟨98952,1,186828⟩]
def c116 : List Block := [⟨8898,1,223683⟩,⟨18453,1,112191⟩,⟨98304,2,184320⟩]
def c117 : List Block := [⟨8898,1,223683⟩,⟨18453,1,112191⟩,⟨98568,2,184524⟩]
def c118 : List Block := [⟨8898,1,223683⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
def covers := [c87,c88,c89,c90,c91,c92,c93,c94,c95,c96,c97,c98,c99,c100,c101,c102,c103,c104,c105,c106,c107,c108,c109,c110,c111,c112,c113,c114,c115,c116,c117,c118]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,3),(⟨5,9,false⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.palette #[11,13,11,16,11,5,11,10,11,12,10,11,12,13,13,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,0,2,0,3,2,0,3,1,1,4,4],.pivot 15 [(⟨2,15,false⟩,11),(⟨3,15,true⟩,12),(⟨6,15,true⟩,13),(⟨14,15,true⟩,14)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,16),(⟨5,6,false⟩,16)],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[16,13,16,14,16,5,16,10,16,12,10,16,12,13,14,16,16],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.pivot 12 [(⟨2,12,true⟩,11),(⟨3,12,false⟩,12),(⟨6,12,false⟩,13),(⟨9,12,false⟩,13)],.palette #[14,16,14,12,14,12,13,9,12,9,12,14,12,13,14,16,16],.palette #[14,16,14,16,14,12,13,9,9,9,12,14,12,13,14,16,16],.palette #[11,11,11,16,11,5,13,10,11,12,10,11,12,13,11,16,16],.palette #[11,11,11,10,11,12,13,10,11,12,10,11,12,13,11,16,16],.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,0,4,4],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.pivot 9 [(⟨3,9,false⟩,26),(⟨9,12,true⟩,27)],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 3 [(⟨3,6,false⟩,26),(⟨3,12,true⟩,29),(⟨3,15,true⟩,27)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,3,0,1,1],.pivot 9 [(⟨3,9,false⟩,29),(⟨6,9,false⟩,31)],.pivot 3 [(⟨3,6,false⟩,27),(⟨3,9,false⟩,27),(⟨3,12,true⟩,31)],.pivot 2 [(⟨2,6,true⟩,28),(⟨2,9,true⟩,30),(⟨2,12,false⟩,32),(⟨2,15,false⟩,33)],.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,9,true⟩,35),(⟨2,12,true⟩,35)],.pivot 4 [(⟨4,10,false⟩,35),(⟨4,12,false⟩,35)],.pivot 2 [(⟨2,12,false⟩,4),(⟨2,15,false⟩,4)],.palette #[14,13,14,12,14,12,13,9,12,9,12,14,12,13,14,16,16],.pivot 0 [(⟨0,13,true⟩,4),(⟨0,16,true⟩,4)]]
private def groups : List PartitionJobs := [(c87,[((.cut 0),0)]),(c88,[((.cut 0),1)]),(c89,[((.cut 0),2)]),(c90,[((.cut 0),4)]),(c91,[((.cut 0),0)]),(c92,[((.cut 0),5)]),(c93,[((.cut 0),1)]),(c94,[((.cut 0),6)]),(c95,[((.cut 0),2)]),(c96,[((.cut 0),0)]),(c97,[((.cut 0),0)]),(c98,[((.cut 0),0)]),(c99,[((.cut 0),7)]),(c100,[((.cut 0),4)]),(c101,[((.cut 1),8),((.cut 13),9),((.cut 3),7),(.anchor,10),(.half,15)]),(c102,[((.cut 0),17)]),(c103,[((.cut 0),18)]),(c104,[((.cut 0),17)]),(c105,[((.cut 0),0)]),(c106,[((.cut 0),4)]),(c107,[((.cut 1),8),((.cut 13),19),((.cut 3),20),(.anchor,10),(.half,21)]),(c108,[((.cut 0),17)]),(c109,[((.cut 0),22)]),(c110,[((.cut 0),23)]),(c111,[((.cut 0),4)]),(c112,[((.cut 1),8),((.cut 13),24),((.cut 3),25),(.anchor,5),(.half,34)]),(c113,[((.cut 1),8),((.cut 13),1),((.cut 3),8),(.anchor,10),(.half,36)]),(c114,[((.cut 1),8),((.cut 13),1),((.cut 3),8),(.anchor,10),(.half,37)]),(c115,[((.cut 0),38)]),(c116,[((.cut 0),39)]),(c117,[((.cut 0),40)]),(c118,[((.cut 0),4)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t89 : RejectedPartition record.model := ⟨c89,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t91 : RejectedPartition record.model := ⟨c91,rejects _ (by decide +kernel)⟩
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
def t94 : RejectedPartition record.model := ⟨c94,rejects _ (by decide +kernel)⟩
def t95 : RejectedPartition record.model := ⟨c95,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT87To118
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT87To118.rejects
