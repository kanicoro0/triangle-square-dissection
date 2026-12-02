import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT32To63
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨648,1,2508⟩,⟨26709,1,222783⟩]
def c33 : List Block := [⟨648,1,2508⟩,⟨26967,1,186108⟩]
def c34 : List Block := [⟨648,1,2508⟩,⟨49429,1,119039⟩]
def c35 : List Block := [⟨648,1,2508⟩,⟨51221,1,22079⟩]
def c36 : List Block := [⟨648,1,2508⟩,⟨57365,1,217151⟩]
def c37 : List Block := [⟨648,1,2508⟩,⟨59445,1,218639⟩]
def c38 : List Block := [⟨648,1,2508⟩,⟨83989,1,165439⟩]
def c39 : List Block := [⟨648,1,2508⟩,⟨116757,1,185919⟩]
def c40 : List Block := [⟨648,1,2508⟩,⟨117015,1,222972⟩]
def c41 : List Block := [⟨648,1,2508⟩,⟨117077,1,210687⟩]
def c42 : List Block := [⟨648,1,2508⟩,⟨124951,1,124476⟩]
def c43 : List Block := [⟨648,1,2508⟩,⟨125013,1,112191⟩]
def c44 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨41226,2,188623⟩]
def c45 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨98562,2,221379⟩]
def c46 : List Block := [⟨704,1,27072⟩,⟨106498,2,122883⟩]
def c47 : List Block := [⟨704,1,27072⟩,⟨124951,1,124476⟩]
def c48 : List Block := [⟨906,1,112911⟩,⟨8256,2,221184⟩,⟨116757,1,185919⟩]
def c49 : List Block := [⟨906,1,112911⟩,⟨18453,1,1599⟩]
def c50 : List Block := [⟨906,1,112911⟩,⟨26709,1,222783⟩,⟨98304,2,184320⟩]
def c51 : List Block := [⟨906,1,112911⟩,⟨125013,1,112191⟩]
def c52 : List Block := [⟨936,1,100668⟩,⟨18453,1,1599⟩]
def c53 : List Block := [⟨968,1,125196⟩,⟨8194,2,208899⟩,⟨116757,1,185919⟩]
def c54 : List Block := [⟨968,1,125196⟩,⟨18453,1,1599⟩]
def c55 : List Block := [⟨968,1,125196⟩,⟨57365,1,217151⟩,⟨67586,2,177667⟩]
def c56 : List Block := [⟨968,1,125196⟩,⟨124951,1,124476⟩]
def c57 : List Block := [⟨1154,1,15171⟩,⟨24597,1,196671⟩]
def c58 : List Block := [⟨1154,1,15171⟩,⟨49429,1,119039⟩]
def c59 : List Block := [⟨1154,1,15171⟩,⟨51221,1,22079⟩]
def c60 : List Block := [⟨1154,1,15171⟩,⟨59421,1,218675⟩]
def c61 : List Block := [⟨1154,1,15171⟩,⟨116757,1,185919⟩]
def c62 : List Block := [⟨1154,1,15171⟩,⟨117077,1,210687⟩]
def c63 : List Block := [⟨1160,1,2892⟩,⟨4640,1,3504⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8384⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,5),(⟨5,9,false⟩,5)],.palette #[2,16,2,12,11,12,6,6,16,6,12,11,12,13,14,16,16],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,7),(⟨2,10,false⟩,8)],.pivot 2 [(⟨2,5,true⟩,7),(⟨2,9,true⟩,8)],.pivot 3 [(⟨2,3,true⟩,6),(⟨3,9,false⟩,9),(⟨3,10,true⟩,10)],.pivot 13 [(⟨6,13,false⟩,11),(⟨7,13,true⟩,11)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.palette #[11,9,11,9,11,12,13,9,9,9,12,11,12,13,14,16,16],.pivot 0 [(⟨0,2,false⟩,15),(⟨0,15,true⟩,6)],.pivot 1 [(⟨1,3,false⟩,16),(⟨1,15,false⟩,6)],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,18),(⟨5,9,false⟩,18)],.pivot 1 [(⟨1,3,false⟩,19)],.pivot 0 [(⟨0,2,false⟩,15),(⟨0,16,false⟩,6)],.pivot 1 [(⟨1,3,false⟩,21),(⟨1,16,true⟩,6)],.palette #[11,13,11,5,11,5,13,9,9,9,13,11,13,13,14,13,13],.pivot 2 [(⟨2,14,false⟩,6),(⟨2,15,true⟩,6)],.dual ⟨#[0,-1,0,0,-1,1,1,-1,-1],0⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1,-1],2⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1,-1],1⟩,.pivot 0 [(⟨0,1,true⟩,25),(⟨0,12,true⟩,26),(⟨0,17,true⟩,27)],.pivot 2 [(⟨2,14,false⟩,28),(⟨2,16,false⟩,28)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 0 [(⟨0,9,true⟩,30)],.pivot 1 [(⟨1,9,false⟩,30)],.pivot 1 [(⟨1,6,false⟩,30)],.pivot 0 [(⟨0,6,true⟩,32),(⟨0,9,true⟩,33)],.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c32,[((.cut 0),0)]),(c33,[((.cut 0),1)]),(c34,[((.cut 0),1)]),(c35,[((.cut 0),0)]),(c36,[((.cut 0),0)]),(c37,[((.cut 0),0)]),(c38,[((.cut 0),0)]),(c39,[((.cut 0),0)]),(c40,[((.cut 0),1)]),(c41,[((.cut 0),1)]),(c42,[((.cut 0),0)]),(c43,[((.cut 0),0)]),(c44,[((.cut 0),2)]),(c45,[((.cut 1),3),((.cut 13),3),((.cut 3),4),(.anchor,12),(.half,13)]),(c46,[((.cut 0),14)]),(c47,[((.cut 0),14)]),(c48,[((.cut 0),17)]),(c49,[((.cut 0),20)]),(c50,[((.cut 0),22)]),(c51,[((.cut 0),6)]),(c52,[((.cut 0),23)]),(c53,[((.cut 0),24)]),(c54,[((.cut 0),0)]),(c55,[((.cut 0),29)]),(c56,[((.cut 0),6)]),(c57,[((.cut 0),13)]),(c58,[((.cut 0),13)]),(c59,[((.cut 0),31)]),(c60,[((.cut 0),31)]),(c61,[((.cut 0),31)]),(c62,[((.cut 0),34)]),(c63,[((.cut 0),35)])]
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
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT32To63
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT32To63.rejects
