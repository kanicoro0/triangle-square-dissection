import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT70To102
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c70 : List Block := [⟨2069,1,1599⟩,⟨8866,1,211443⟩,⟨16648,2,118988⟩]
def c71 : List Block := [⟨2069,1,1599⟩,⟨8866,1,211443⟩,⟨16704,2,123072⟩]
def c72 : List Block := [⟨2069,1,1599⟩,⟨13346,1,212787⟩,⟨16648,2,118988⟩]
def c73 : List Block := [⟨2069,1,1599⟩,⟨16384,2,98304⟩,⟨41610,1,125391⟩]
def c74 : List Block := [⟨2069,1,1599⟩,⟨16384,2,98304⟩,⟨41666,1,121283⟩]
def c75 : List Block := [⟨2069,1,1599⟩,⟨16384,2,98304⟩,⟨41898,1,125247⟩]
def c76 : List Block := [⟨2069,1,1599⟩,⟨16384,2,98304⟩,⟨41930,1,100623⟩]
def c77 : List Block := [⟨2069,1,1599⟩,⟨16384,2,98304⟩,⟨41954,1,121139⟩]
def c78 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨33416,1,186828⟩]
def c79 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨37896,1,188172⟩]
def c80 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨41672,1,113100⟩]
def c81 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨46152,1,114444⟩]
def c82 : List Block := [⟨2069,1,1599⟩,⟨16704,2,123072⟩,⟨33410,1,178627⟩]
def c83 : List Block := [⟨2069,1,1599⟩,⟨16704,2,123072⟩,⟨41610,1,125391⟩]
def c84 : List Block := [⟨2069,1,1599⟩,⟨17026,1,113091⟩,⟨41288,2,110796⟩]
def c85 : List Block := [⟨2069,1,1599⟩,⟨21506,1,114435⟩,⟨41288,2,110796⟩]
def c86 : List Block := [⟨2327,1,14076⟩,⟨16384,2,98304⟩,⟨41672,1,113100⟩]
def c87 : List Block := [⟨2327,1,14076⟩,⟨16384,2,98304⟩,⟨42184,1,113484⟩]
def c88 : List Block := [⟨2327,1,14076⟩,⟨16384,2,98304⟩,⟨46152,1,114444⟩]
def c89 : List Block := [⟨2357,1,1743⟩,⟨5184,1,28416⟩,⟨16384,2,98304⟩]
def c90 : List Block := [⟨2357,1,1743⟩,⟨8194,2,208899⟩,⟨17032,1,121292⟩]
def c91 : List Block := [⟨2357,1,1743⟩,⟨8194,2,208899⟩,⟨17544,1,121676⟩]
def c92 : List Block := [⟨2357,1,1743⟩,⟨8194,2,208899⟩,⟨21512,1,122636⟩]
def c93 : List Block := [⟨2357,1,1743⟩,⟨8256,2,221184⟩,⟨17026,1,113091⟩]
def c95 : List Block := [⟨2357,1,1743⟩,⟨16384,2,98304⟩,⟨41666,1,121283⟩]
def c96 : List Block := [⟨2357,1,1743⟩,⟨16384,2,98304⟩,⟨42178,1,121667⟩]
def c97 : List Block := [⟨2357,1,1743⟩,⟨16384,2,98304⟩,⟨46146,1,122627⟩]
def c98 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩,⟨41610,1,125391⟩]
def c99 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩,⟨42122,1,125775⟩]
def c100 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩,⟨46090,1,126735⟩]
def c101 : List Block := [⟨5122,1,16131⟩,⟨16384,2,98304⟩,⟨43357,1,112371⟩]
def c102 : List Block := [⟨5122,1,16131⟩,⟨18453,1,99903⟩,⟨41288,2,110796⟩]
def covers := [c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,c90,c91,c92,c93,c95,c96,c97,c98,c99,c100,c101,c102]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],524⟩,.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨2,9,true⟩,1),(⟨3,9,false⟩,1)],.pivot 0 [(⟨0,4,false⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[0,1,2,3,2,1,4,4,3,4,1,0,1,1,3,4],.dual ⟨#[-1,0,-1,0,0,1,0,0,0],0⟩,.pivot 1 [(⟨1,4,true⟩,5),(⟨1,9,false⟩,6),(⟨1,10,true⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[4,13,4,13,4,13,6,13,13,13,6,11,6,13,14,13],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,11),(⟨5,9,false⟩,11)],.pivot 1 [(⟨1,3,false⟩,12)],.dual ⟨#[-1,-1,1,0,0,1,0,0,-1],0⟩,.pivot 9 [(⟨2,9,true⟩,14),(⟨3,9,false⟩,14)],.pivot 0 [(⟨0,4,false⟩,15)],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 2 [(⟨2,7,false⟩,12),(⟨2,13,true⟩,12)],.pivot 2 [(⟨2,6,true⟩,12),(⟨2,13,true⟩,12)],.pivot 12 [(⟨6,12,true⟩,18),(⟨7,12,false⟩,19)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 6 [(⟨4,6,true⟩,22),(⟨5,6,false⟩,22)],.pivot 2 [(⟨2,10,false⟩,23),(⟨2,13,true⟩,23)],.pivot 2 [(⟨2,9,true⟩,23),(⟨2,13,true⟩,23)],.pivot 12 [(⟨9,12,true⟩,24),(⟨10,12,false⟩,25)],.dual ⟨#[0,0,0,0,0,0,0,0,0],515⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,-1,0,1,0,1,0,0,-1],0⟩]
private def groups : List PartitionJobs := [(c70,[((.cut 0),0)]),(c71,[((.cut 0),3)]),(c72,[((.cut 1),0),((.cut 13),4),((.cut 3),4),(.anchor,7),(.half,8)]),(c73,[((.cut 0),4)]),(c74,[((.cut 0),9)]),(c75,[((.cut 0),10)]),(c76,[((.cut 0),13)]),(c77,[((.cut 0),16)]),(c78,[((.cut 0),8)]),(c79,[((.cut 0),1)]),(c80,[((.cut 0),8)]),(c81,[((.cut 0),1)]),(c82,[((.cut 0),9)]),(c83,[((.cut 0),13)]),(c84,[((.cut 0),9)]),(c85,[((.cut 0),17)]),(c86,[((.cut 0),20)]),(c87,[((.cut 1),8),((.cut 13),21),((.cut 3),21),(.anchor,9),(.half,22)]),(c88,[((.cut 0),26)]),(c89,[((.cut 0),4)]),(c90,[((.cut 0),27)]),(c91,[((.cut 1),8),((.cut 13),8),((.cut 3),4),(.anchor,28),(.half,9)]),(c92,[((.cut 0),1)]),(c93,[((.cut 0),2)]),(c95,[((.cut 0),2)]),(c96,[((.cut 1),9),((.cut 13),9),((.cut 3),4),(.anchor,28),(.half,29)]),(c97,[((.cut 0),17)]),(c98,[((.cut 0),4)]),(c99,[((.cut 0),4)]),(c100,[((.cut 0),4)]),(c101,[((.cut 0),17)]),(c102,[((.cut 0),17)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t95 : RejectedPartition record.model := ⟨c95,rejects _ (by decide +kernel)⟩
def t96 : RejectedPartition record.model := ⟨c96,rejects _ (by decide +kernel)⟩
def t97 : RejectedPartition record.model := ⟨c97,rejects _ (by decide +kernel)⟩
def t98 : RejectedPartition record.model := ⟨c98,rejects _ (by decide +kernel)⟩
def t99 : RejectedPartition record.model := ⟨c99,rejects _ (by decide +kernel)⟩
def t100 : RejectedPartition record.model := ⟨c100,rejects _ (by decide +kernel)⟩
def t101 : RejectedPartition record.model := ⟨c101,rejects _ (by decide +kernel)⟩
def t102 : RejectedPartition record.model := ⟨c102,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT70To102
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT70To102.rejects
