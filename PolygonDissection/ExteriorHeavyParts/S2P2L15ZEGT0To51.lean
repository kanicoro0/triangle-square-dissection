import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT0To51
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨33472,1,190912⟩]
def c1 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨24584,2,217100⟩,⟨33472,1,190912⟩]
def c6 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨49410,2,221379⟩]
def c8 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨4640,1,3504⟩,⟨8256,2,221184⟩]
def c9 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨4640,1,3504⟩,⟨49152,2,184320⟩]
def c22 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨16648,2,118988⟩,⟨33472,1,190912⟩]
def c25 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩]
def c26 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨10325,1,222783⟩]
def c27 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨26677,1,218639⟩]
def c28 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨51221,1,185919⟩]
def c29 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨59477,1,112191⟩]
def c30 : List Block := [⟨258,2,110787⟩,⟨1216,1,27456⟩,⟨51221,1,185919⟩]
def c31 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨8904,1,223692⟩]
def c32 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨25256,1,219644⟩]
def c34 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨49800,1,186828⟩]
def c35 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨58056,1,113100⟩]
def c36 : List Block := [⟨258,2,110787⟩,⟨5128,1,3852⟩,⟨26677,1,218639⟩]
def c37 : List Block := [⟨258,2,110787⟩,⟨8904,1,223692⟩,⟨51221,1,185919⟩]
def c38 : List Block := [⟨258,2,110787⟩,⟨9384,1,199548⟩,⟨51221,1,185919⟩]
def c39 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨17544,1,23372⟩]
def c40 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨33928,1,166732⟩]
def c41 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨49800,1,186828⟩]
def c42 : List Block := [⟨258,2,110787⟩,⟨26653,1,218675⟩,⟨33952,1,166768⟩]
def c43 : List Block := [⟨264,2,98508⟩,⟨642,1,14787⟩,⟨2069,1,1599⟩]
def c44 : List Block := [⟨264,2,98508⟩,⟨642,1,14787⟩,⟨59477,1,112191⟩]
def c45 : List Block := [⟨264,2,98508⟩,⟨672,1,2544⟩,⟨2069,1,1599⟩]
def c46 : List Block := [⟨264,2,98508⟩,⟨672,1,2544⟩,⟨59415,1,124476⟩]
def c47 : List Block := [⟨264,2,98508⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
def c48 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨17056,1,23024⟩]
def c49 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨41666,1,121283⟩]
def c50 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨58018,1,125427⟩]
def c51 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨58050,1,100803⟩]
def covers := [c0,c1,c6,c8,c9,c22,c25,c26,c27,c28,c29,c30,c31,c32,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.palette #[4,1,4,5,4,5,6,6,1,13,6,15,13,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,7),(⟨2,10,false⟩,7),(⟨2,17,false⟩,8)],.palette #[0,1,2,3,2,3,4,4,1,3,4,0,3,3,0,2],.palette #[0,1,0,2,0,2,3,3,1,4,3,0,4,4,0,0],.pivot 10 [(⟨2,10,false⟩,7),(⟨3,10,true⟩,7),(⟨4,10,false⟩,8),(⟨5,10,true⟩,10),(⟨10,17,false⟩,11)],.pivot 3 [(⟨3,5,false⟩,9),(⟨3,10,true⟩,7),(⟨3,17,true⟩,12)],.palette #[0,1,2,3,0,3,4,4,1,3,4,2,3,3,2,0],.pivot 10 [(⟨2,10,false⟩,14),(⟨3,10,true⟩,7),(⟨4,10,false⟩,8),(⟨5,10,true⟩,8),(⟨10,17,false⟩,11)],.pivot 3 [(⟨3,5,false⟩,9),(⟨3,10,true⟩,7),(⟨3,17,true⟩,15)],.pivot 0 [(⟨0,12,true⟩,13),(⟨0,15,true⟩,16)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[4,1,4,5,4,5,15,13,1,13,15,11,15,13,13,15],.pivot 2 [(⟨2,14,false⟩,2),(⟨2,17,false⟩,2)],.palette #[4,1,4,5,4,5,6,13,1,6,13,15,6,13,15,15],.palette #[0,1,2,3,2,3,4,3,1,4,3,0,4,3,0,2],.palette #[0,1,0,2,0,2,3,4,1,3,4,0,3,4,0,0],.pivot 9 [(⟨2,9,true⟩,7),(⟨3,9,false⟩,7),(⟨4,9,true⟩,8),(⟨5,9,false⟩,22),(⟨9,17,true⟩,23)],.palette #[0,1,2,3,0,3,4,3,1,4,3,2,4,3,2,0],.pivot 9 [(⟨2,9,true⟩,25),(⟨3,9,false⟩,7),(⟨4,9,true⟩,8),(⟨5,9,false⟩,8),(⟨9,17,true⟩,23)],.pivot 0 [(⟨0,12,true⟩,24),(⟨0,15,true⟩,26)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 2 [(⟨2,14,true⟩,2),(⟨2,17,true⟩,2)],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[4,13,4,3,4,13,6,13,8,13,6,11,6,13,13,13]]
private def groups : List PartitionJobs := [(c0,[((.cut 0),0)]),(c1,[((.cut 0),2)]),(c6,[((.cut 0),2)]),(c8,[((.cut 0),3)]),(c9,[((.cut 0),3)]),(c22,[((.cut 0),2)]),(c25,[((.cut 0),0)]),(c26,[((.cut 0),0)]),(c27,[((.cut 0),0)]),(c28,[((.cut 0),0)]),(c29,[((.cut 0),0)]),(c30,[((.cut 1),4),((.cut 13),5),((.cut 3),5),(.anchor,6),(.half,17)]),(c31,[((.cut 0),18)]),(c32,[((.cut 0),19)]),(c34,[((.cut 0),18)]),(c35,[((.cut 0),0)]),(c36,[((.cut 0),0)]),(c37,[((.cut 0),20)]),(c38,[((.cut 1),21),((.cut 13),5),((.cut 3),5),(.anchor,6),(.half,27)]),(c39,[((.cut 1),0),((.cut 13),28),((.cut 3),0),(.anchor,6),(.half,29)]),(c40,[((.cut 1),0),((.cut 13),28),((.cut 3),0),(.anchor,6),(.half,29)]),(c41,[((.cut 0),30)]),(c42,[((.cut 1),1),((.cut 13),5),((.cut 3),1),(.anchor,0),(.half,31)]),(c43,[((.cut 0),32)]),(c44,[((.cut 0),32)]),(c45,[((.cut 0),1)]),(c46,[((.cut 0),1)]),(c47,[((.cut 0),33)]),(c48,[((.cut 0),34)]),(c49,[((.cut 0),32)]),(c50,[((.cut 0),35)]),(c51,[((.cut 0),32)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT0To51
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.ZEGT0To51.rejects
