import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT49To86
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c49 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨106824,2,110796⟩]
def c50 : List Block := [⟨642,1,2499⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
def c51 : List Block := [⟨642,1,2499⟩,⟨18717,1,112371⟩,⟨106560,2,110592⟩]
def c52 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨100693,1,210687⟩]
def c53 : List Block := [⟨642,1,2499⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
def c54 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
def c55 : List Block := [⟨704,1,27072⟩,⟨2069,1,99903⟩,⟨122882,2,122883⟩]
def c56 : List Block := [⟨704,1,27072⟩,⟨2327,1,100092⟩,⟨122888,2,122892⟩]
def c57 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨117021,1,222963⟩]
def c58 : List Block := [⟨906,1,2319⟩,⟨2069,1,99903⟩,⟨16384,2,12288⟩]
def c59 : List Block := [⟨906,1,2319⟩,⟨2069,1,99903⟩,⟨122912,2,122928⟩]
def c60 : List Block := [⟨906,1,2319⟩,⟨8256,2,221184⟩,⟨18453,1,112191⟩]
def c61 : List Block := [⟨906,1,2319⟩,⟨18453,1,112191⟩,⟨40992,2,217136⟩]
def c62 : List Block := [⟨906,1,2319⟩,⟨18453,1,112191⟩,⟨98304,2,184320⟩]
def c63 : List Block := [⟨906,1,2319⟩,⟨18453,1,112191⟩,⟨106560,2,110592⟩]
def c64 : List Block := [⟨962,1,26883⟩,⟨2069,1,99903⟩,⟨122888,2,122892⟩]
def c65 : List Block := [⟨1154,1,2883⟩,⟨2389,1,124671⟩,⟨122888,2,122892⟩]
def c71 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨100693,1,210687⟩]
def c73 : List Block := [⟨1154,1,2883⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
def c74 : List Block := [⟨1216,1,27456⟩,⟨2327,1,100092⟩,⟨122888,2,122892⟩]
def c75 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨117021,1,222963⟩]
def c76 : List Block := [⟨1216,1,27456⟩,⟨18453,1,112191⟩,⟨98562,2,184515⟩]
def c77 : List Block := [⟨2069,1,99903⟩,⟨9354,1,199503⟩,⟨16384,2,12288⟩]
def c78 : List Block := [⟨2069,1,99903⟩,⟨9410,1,224067⟩,⟨16648,2,12492⟩]
def c79 : List Block := [⟨2069,1,99903⟩,⟨10026,1,197247⟩,⟨16384,2,12288⟩]
def c80 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨42442,1,211855⟩]
def c81 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨42562,1,209539⟩]
def c82 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨66690,1,166723⟩]
def c83 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨67338,1,164431⟩]
def c84 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨99778,1,179075⟩]
def c85 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨99904,1,176768⟩]
def c86 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨107202,1,113091⟩]
def covers := [c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63,c64,c65,c71,c73,c74,c75,c76,c77,c78,c79,c80,c81,c82,c83,c84,c85,c86]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8195⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,4),(⟨5,9,false⟩,4)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],16384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.palette #[14,3,14,3,14,16,13,9,9,9,16,14,16,13,14,16,16],.palette #[14,3,14,3,14,13,16,9,9,9,16,14,16,13,14,13,16],.palette #[14,3,14,3,14,13,13,9,9,9,13,14,13,13,14,16,16],.palette #[11,3,11,3,11,12,13,9,9,9,12,11,12,13,11,13,13],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.pivot 12 [(⟨12,13,true⟩,6),(⟨12,16,false⟩,15),(⟨12,17,true⟩,15)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1,-1],0⟩,.pivot 4 [(⟨4,5,true⟩,16),(⟨4,7,false⟩,17),(⟨4,10,false⟩,17)],.pivot 0 [(⟨0,6,true⟩,18),(⟨0,9,true⟩,18)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],8192⟩,.pivot 12 [(⟨12,13,false⟩,6),(⟨12,14,false⟩,20),(⟨12,16,false⟩,15),(⟨12,16,true⟩,15)],.pivot 4 [(⟨4,5,true⟩,21),(⟨4,7,false⟩,17),(⟨4,10,false⟩,17)],.pivot 0 [(⟨0,6,true⟩,22),(⟨0,9,true⟩,22)],.palette #[4,1,4,4,4,5,6,6,16,12,6,16,12,13,16,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],8240⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8204⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8192⟩,.pivot 2 [(⟨2,3,false⟩,27),(⟨2,12,false⟩,28),(⟨2,12,true⟩,28),(⟨2,15,false⟩,28),(⟨2,15,true⟩,28)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 10 [(⟨2,10,false⟩,31),(⟨3,10,true⟩,31),(⟨4,10,false⟩,32),(⟨5,10,true⟩,32)],.pivot 0 [(⟨0,12,false⟩,33),(⟨0,15,false⟩,33)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],128⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],32816⟩,.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,-1,-1,0],0⟩,.palette #[11,13,11,12,11,12,13,9,12,9,12,11,12,13,14,13,13]]
private def groups : List PartitionJobs := [(c49,[((.cut 0),0)]),(c50,[((.cut 0),1)]),(c51,[((.cut 0),1)]),(c52,[((.cut 0),1)]),(c53,[((.cut 0),1)]),(c54,[((.cut 0),1)]),(c55,[((.cut 0),2)]),(c56,[((.cut 0),3)]),(c57,[((.cut 0),5)]),(c58,[((.cut 0),6)]),(c59,[((.cut 0),7)]),(c60,[((.cut 0),8)]),(c61,[((.cut 0),9)]),(c62,[((.cut 0),10)]),(c63,[((.cut 0),11)]),(c64,[((.cut 0),0)]),(c65,[((.cut 1),0),((.cut 13),0),((.cut 3),12),(.anchor,13),(.half,14)]),(c71,[((.cut 1),0),((.cut 13),0),((.cut 3),19),(.anchor,13),(.half,14)]),(c73,[((.cut 1),0),((.cut 13),0),((.cut 3),23),(.anchor,13),(.half,14)]),(c74,[((.cut 0),3)]),(c75,[((.cut 1),24),((.cut 13),25),((.cut 3),26),(.anchor,13),(.half,29)]),(c76,[((.cut 1),30),((.cut 13),7),((.cut 3),7),(.anchor,13),(.half,34)]),(c77,[((.cut 0),35)]),(c78,[((.cut 1),0),((.cut 13),7),((.cut 3),36),(.anchor,37),(.half,38)]),(c79,[((.cut 0),30)]),(c80,[((.cut 0),39)]),(c81,[((.cut 0),40)]),(c82,[((.cut 0),35)]),(c83,[((.cut 0),41)]),(c84,[((.cut 0),39)]),(c85,[((.cut 0),7)]),(c86,[((.cut 0),42)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT49To86
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT49To86.rejects
