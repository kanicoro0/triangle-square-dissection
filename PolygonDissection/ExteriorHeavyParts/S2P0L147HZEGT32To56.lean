import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGT32To56
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨24917,1,221439⟩,⟨229376,2,221184⟩]
def c33 : List Block := [⟨26967,1,222972⟩,⟨32768,2,110592⟩,⟨196608,2,184320⟩]
def c34 : List Block := [⟨26967,1,222972⟩,⟨32768,2,110592⟩,⟨197256,1,186828⟩]
def c35 : List Block := [⟨26967,1,222972⟩,⟨32768,2,110592⟩,⟨197768,1,187212⟩]
def c36 : List Block := [⟨26967,1,222972⟩,⟨229376,2,221184⟩]
def c37 : List Block := [⟨32768,2,110592⟩,⟨84309,1,218879⟩]
def c38 : List Block := [⟨33410,1,113091⟩,⟨81928,2,217100⟩]
def c39 : List Block := [⟨33410,1,113091⟩,⟨196608,2,184320⟩]
def c40 : List Block := [⟨33410,1,113091⟩,⟨198664,2,185868⟩]
def c41 : List Block := [⟨33410,1,113091⟩,⟨223317,1,112191⟩]
def c42 : List Block := [⟨33674,1,112911⟩,⟨223317,1,112191⟩]
def c43 : List Block := [⟨33922,1,113475⟩,⟨81928,2,217100⟩]
def c44 : List Block := [⟨33928,1,113484⟩,⟨196608,2,184320⟩]
def c45 : List Block := [⟨39946,1,112911⟩,⟨196608,2,184320⟩]
def c46 : List Block := [⟨57685,1,184575⟩,⟨70658,1,24323⟩]
def c47 : List Block := [⟨57685,1,184575⟩,⟨72714,1,22799⟩]
def c48 : List Block := [⟨57685,1,184575⟩,⟨201730,1,188163⟩]
def c49 : List Block := [⟨57685,1,184575⟩,⟨203786,1,186639⟩]
def c50 : List Block := [⟨59735,1,186108⟩,⟨65536,2,20480⟩]
def c51 : List Block := [⟨59735,1,186108⟩,⟨196608,2,184320⟩]
def c52 : List Block := [⟨65536,2,20480⟩,⟨174421,1,218879⟩]
def c53 : List Block := [⟨65536,2,20480⟩,⟨190807,1,22268⟩]
def c54 : List Block := [⟨66178,1,22979⟩,⟨190549,1,22079⟩]
def c55 : List Block := [⟨66442,1,22799⟩,⟨190549,1,22079⟩]
def c56 : List Block := [⟨254293,1,255⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55,c56]
private def nodes : Array Node := #[.palette #[8,12,8,12,8,12,6,12,8,12,12,12,12,14,14,17,17,17],.palette #[11,11,11,12,11,12,6,12,11,12,12,11,12,14,14,15,17,17],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,2),(⟨5,9,false⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[14,14,14,17,14,5,6,10,11,12,10,11,12,14,14,15,17,17],.palette #[11,11,11,10,11,12,6,10,11,12,10,11,12,14,14,15,17,17],.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,4,4,5,6,6],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 3 [(⟨3,9,false⟩,8),(⟨3,14,false⟩,9),(⟨3,17,false⟩,10)],.pivot 3 [(⟨3,6,false⟩,8),(⟨3,14,false⟩,9),(⟨3,17,false⟩,10)],.palette #[0,0,0,1,0,2,3,4,0,2,4,0,2,0,0,5,1,1],.pivot 3 [(⟨3,6,false⟩,9),(⟨3,9,false⟩,9),(⟨3,17,false⟩,13)],.pivot 3 [(⟨3,6,false⟩,10),(⟨3,9,false⟩,10),(⟨3,14,false⟩,13)],.pivot 2 [(⟨2,6,true⟩,11),(⟨2,9,true⟩,12),(⟨2,14,true⟩,14),(⟨2,17,true⟩,15)],.palette #[11,11,11,12,11,12,6,12,11,12,12,11,12,14,14,17,17,17],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],16384⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[14,15,14,12,14,12,6,9,12,9,12,14,12,14,14,15,14,14],.palette #[14,15,14,15,14,12,6,9,9,9,12,14,12,14,14,15,14,14],.palette #[14,16,14,17,14,17,6,17,14,17,12,17,12,14,14,14,16,17],.palette #[14,16,14,16,14,17,6,17,14,17,12,12,12,14,14,14,16,17],.palette #[14,17,14,11,14,11,6,11,14,11,12,11,12,14,14,14,17,17],.palette #[14,17,14,17,14,9,6,9,14,9,12,12,12,14,14,14,17,17],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],229379⟩,.palette #[14,16,14,12,14,12,6,9,12,9,12,14,12,14,14,14,16,14],.palette #[14,16,14,16,14,12,6,9,9,9,12,14,12,14,14,14,16,14],.palette #[8,12,8,12,8,12,6,12,8,12,12,12,12,14,14,14,14,14]]
private def groups : List PartitionJobs := [(c32,[((.cut 0),0)]),(c33,[((.cut 0),1)]),(c34,[((.cut 0),3)]),(c35,[((.cut 1),4),((.cut 13),5),((.cut 3),6),(.anchor,7),(.half,16)]),(c36,[((.cut 0),17)]),(c37,[((.cut 0),18)]),(c38,[((.cut 0),19)]),(c39,[((.cut 0),19)]),(c40,[((.cut 0),19)]),(c41,[((.cut 0),20)]),(c42,[((.cut 0),21)]),(c43,[((.cut 0),19)]),(c44,[((.cut 0),19)]),(c45,[((.cut 0),19)]),(c46,[((.cut 0),22)]),(c47,[((.cut 0),23)]),(c48,[((.cut 0),24)]),(c49,[((.cut 0),25)]),(c50,[((.cut 0),26)]),(c51,[((.cut 0),27)]),(c52,[((.cut 0),28)]),(c53,[((.cut 0),29)]),(c54,[((.cut 0),30)]),(c55,[((.cut 0),31)]),(c56,[((.cut 0),32)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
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
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGT32To56
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGT32To56.rejects
