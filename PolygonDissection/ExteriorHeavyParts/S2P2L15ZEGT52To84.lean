import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT52To84
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c52 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨58080,1,113136⟩]
def c53 : List Block := [⟨264,2,98508⟩,⟨5122,1,16131⟩,⟨59477,1,112191⟩]
def c54 : List Block := [⟨264,2,98508⟩,⟨5152,1,3888⟩,⟨59415,1,124476⟩]
def c55 : List Block := [⟨264,2,98508⟩,⟨9378,1,211827⟩,⟨18453,1,22079⟩]
def c56 : List Block := [⟨264,2,98508⟩,⟨18453,1,22079⟩,⟨33922,1,179011⟩]
def c57 : List Block := [⟨264,2,98508⟩,⟨18453,1,22079⟩,⟨41666,1,121283⟩]
def c59 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩]
def c60 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨10263,1,210492⟩]
def c61 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨51221,1,185919⟩]
def c62 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨59415,1,124476⟩]
def c63 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨26653,1,218675⟩]
def c64 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨51221,1,185919⟩]
def c65 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨8842,1,211407⟩]
def c66 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨25256,1,219644⟩]
def c67 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨33410,1,178627⟩]
def c68 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨49800,1,186828⟩]
def c69 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩,⟨57994,1,125391⟩]
def c70 : List Block := [⟨320,2,123072⟩,⟨8842,1,211407⟩,⟨51221,1,185919⟩]
def c71 : List Block := [⟨320,2,123072⟩,⟨9384,1,199548⟩,⟨51221,1,185919⟩]
def c72 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩,⟨17544,1,23372⟩]
def c73 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩,⟨33928,1,166732⟩]
def c74 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩,⟨49800,1,186828⟩]
def c75 : List Block := [⟨320,2,123072⟩,⟨26653,1,218675⟩,⟨33410,1,178627⟩]
def c76 : List Block := [⟨320,2,123072⟩,⟨26653,1,218675⟩,⟨37890,1,179971⟩]
def c77 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩]
def c78 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨32768,2,163840⟩]
def c79 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨49472,2,209088⟩]
def c80 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨57408,2,110592⟩]
def c81 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨57672,2,12492⟩]
def c82 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c83 : List Block := [⟨642,1,14787⟩,⟨24904,2,176332⟩,⟨34837,1,165439⟩]
def c84 : List Block := [⟨642,1,14787⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
def covers := [c52,c53,c54,c55,c56,c57,c59,c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,c80,c81,c82,c83,c84]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.pivot 1 [(⟨1,10,true⟩,1)],.pivot 1 [(⟨1,9,false⟩,1)],.pivot 0 [(⟨0,9,true⟩,2),(⟨0,10,false⟩,3)],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.palette #[4,13,4,3,4,13,15,13,8,15,13,14,15,13,14,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],64⟩,.dual ⟨#[-1,-1,1,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,9,true⟩,8)],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,13),(⟨5,9,false⟩,13)],.pivot 1 [(⟨1,3,false⟩,14)],.palette #[11,15,11,5,11,5,6,13,6,13,15,11,15,13,13,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.pivot 9 [(⟨4,9,true⟩,5),(⟨5,9,false⟩,5)],.pivot 1 [(⟨1,3,false⟩,19)],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.pivot 0 [(⟨0,2,false⟩,21),(⟨0,17,false⟩,19)],.pivot 1 [(⟨1,3,false⟩,22),(⟨1,17,true⟩,19)],.palette #[4,1,4,5,4,5,6,13,6,1,13,15,1,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,26),(⟨2,9,true⟩,26),(⟨2,17,false⟩,27)],.pivot 4 [(⟨2,4,false⟩,27),(⟨4,9,true⟩,27)],.pivot 3 [(⟨3,5,false⟩,28),(⟨3,9,false⟩,26),(⟨3,17,true⟩,29)],.pivot 0 [(⟨0,10,false⟩,30),(⟨0,12,true⟩,30)],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 2 [(⟨2,12,false⟩,19),(⟨2,17,true⟩,19)],.pivot 0 [(⟨0,17,true⟩,8)],.dual ⟨#[-1,0,1,0,-1,0,1,-1,-1],32⟩,.palette #[11,15,11,11,11,5,8,9,8,9,15,11,15,13,13,15],.pivot 1 [(⟨1,7,true⟩,8)],.pivot 1 [(⟨1,6,false⟩,8)],.pivot 0 [(⟨0,6,true⟩,37),(⟨0,7,false⟩,38)]]
private def groups : List PartitionJobs := [(c52,[((.cut 0),0)]),(c53,[((.cut 0),4)]),(c54,[((.cut 0),5)]),(c55,[((.cut 1),6),((.cut 13),7),((.cut 3),8),(.anchor,9),(.half,10)]),(c56,[((.cut 0),11)]),(c57,[((.cut 0),8)]),(c59,[((.cut 0),12)]),(c60,[((.cut 0),12)]),(c61,[((.cut 0),12)]),(c62,[((.cut 0),12)]),(c63,[((.cut 0),11)]),(c64,[((.cut 0),11)]),(c65,[((.cut 0),15)]),(c66,[((.cut 0),16)]),(c67,[((.cut 0),17)]),(c68,[((.cut 0),18)]),(c69,[((.cut 0),20)]),(c70,[((.cut 0),23)]),(c71,[((.cut 1),24),((.cut 13),1),((.cut 3),1),(.anchor,25),(.half,31)]),(c72,[((.cut 1),12),((.cut 13),7),((.cut 3),12),(.anchor,17),(.half,32)]),(c73,[((.cut 1),12),((.cut 13),7),((.cut 3),12),(.anchor,17),(.half,32)]),(c74,[((.cut 0),33)]),(c75,[((.cut 0),34)]),(c76,[((.cut 1),17),((.cut 13),35),((.cut 3),36),(.anchor,12),(.half,5)]),(c77,[((.cut 0),17)]),(c78,[((.cut 0),17)]),(c79,[((.cut 0),17)]),(c80,[((.cut 0),17)]),(c81,[((.cut 0),17)]),(c82,[((.cut 0),39)]),(c83,[((.cut 0),17)]),(c84,[((.cut 0),39)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT52To84
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT52To84.rejects
