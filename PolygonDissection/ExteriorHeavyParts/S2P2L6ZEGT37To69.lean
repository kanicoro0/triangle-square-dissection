import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT37To69
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c37 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨24904,2,176332⟩]
def c38 : List Block := [⟨642,1,14787⟩,⟨2069,1,1599⟩,⟨57672,2,12492⟩]
def c39 : List Block := [⟨642,1,14787⟩,⟨16384,2,98304⟩,⟨43357,1,112371⟩]
def c40 : List Block := [⟨642,1,14787⟩,⟨18453,1,99903⟩,⟨41288,2,110796⟩]
def c41 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
def c42 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨16384,2,98304⟩]
def c43 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨16704,2,123072⟩]
def c44 : List Block := [⟨672,1,2544⟩,⟨8194,2,208899⟩,⟨18717,1,120563⟩]
def c45 : List Block := [⟨672,1,2544⟩,⟨10263,1,210492⟩,⟨16648,2,118988⟩]
def c46 : List Block := [⟨672,1,2544⟩,⟨10325,1,222783⟩,⟨16642,2,110787⟩]
def c47 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩]
def c48 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨16384,2,98304⟩]
def c49 : List Block := [⟨704,1,27072⟩,⟨2357,1,1743⟩,⟨16384,2,98304⟩]
def c50 : List Block := [⟨930,1,14643⟩,⟨2069,1,1599⟩,⟨16384,2,98304⟩]
def c51 : List Block := [⟨992,1,26928⟩,⟨2069,1,1599⟩,⟨16384,2,98304⟩]
def c52 : List Block := [⟨1154,1,15171⟩,⟨10269,1,218675⟩,⟨16704,2,123072⟩]
def c53 : List Block := [⟨1154,1,15171⟩,⟨16384,2,98304⟩,⟨43357,1,112371⟩]
def c55 : List Block := [⟨1216,1,27456⟩,⟨2357,1,1743⟩,⟨16384,2,98304⟩]
def c56 : List Block := [⟨2069,1,1599⟩,⟨5122,1,16131⟩,⟨24904,2,176332⟩]
def c57 : List Block := [⟨2069,1,1599⟩,⟨5122,1,16131⟩,⟨57672,2,12492⟩]
def c58 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨16648,2,118988⟩]
def c59 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17032,1,121292⟩]
def c60 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17320,1,121148⟩]
def c61 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨21512,1,122636⟩]
def c62 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨21800,1,122876⟩]
def c63 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨50120,1,211212⟩]
def c64 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨54600,1,212940⟩]
def c65 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨50058,1,223503⟩]
def c66 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨50114,1,219395⟩]
def c67 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17026,1,113091⟩]
def c68 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17314,1,112947⟩]
def c69 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨50058,1,223503⟩]
def covers := [c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c55,c56,c57,c58,c59,c60,c61,c62,c63,c64,c65,c66,c67,c68,c69]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,7,true⟩,1)],.pivot 1 [(⟨1,6,false⟩,1)],.pivot 0 [(⟨0,6,true⟩,2),(⟨0,7,false⟩,3)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.palette #[4,15,4,15,4,5,6,6,15,6,15,11,15,13,15,15],.palette #[4,15,4,15,4,5,6,9,12,9,12,11,12,13,15,15],.palette #[11,15,11,15,11,5,6,9,15,9,15,11,15,13,15,15],.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨2,9,true⟩,11),(⟨3,9,false⟩,11)],.palette #[4,15,11,15,4,5,6,6,15,6,15,11,15,13,15,15],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,13),(⟨0,10,false⟩,14)],.pivot 0 [(⟨0,3,true⟩,13),(⟨0,9,true⟩,14)],.pivot 1 [(⟨0,1,true⟩,12),(⟨1,9,false⟩,15),(⟨1,10,true⟩,16)],.palette #[4,14,11,14,4,5,6,6,14,6,14,11,14,13,14,14],.pivot 0 [(⟨0,3,true⟩,18),(⟨0,10,false⟩,14)],.pivot 0 [(⟨0,3,true⟩,18),(⟨0,9,true⟩,14)],.pivot 1 [(⟨0,1,true⟩,12),(⟨1,9,false⟩,19),(⟨1,10,true⟩,20)],.pivot 12 [(⟨12,15,false⟩,17),(⟨12,15,true⟩,21)],.dual ⟨#[-1,1,-1,0,0,1,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[-1,-1,1,0,0,1,0,0,-1],0⟩,.pivot 9 [(⟨2,9,true⟩,25),(⟨3,9,false⟩,25)],.pivot 0 [(⟨0,4,false⟩,26)],.dual ⟨#[0,0,-1,0,-1,1,1,-1,-1],0⟩,.pivot 1 [(⟨1,9,false⟩,1)],.pivot 0 [(⟨0,6,true⟩,29),(⟨0,9,true⟩,3)],.pivot 9 [(⟨4,9,true⟩,6),(⟨5,9,false⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],515⟩,.palette #[0,1,0,2,3,2,4,4,2,4,2,3,2,1,2,4],.dual ⟨#[0,-1,-1,0,0,1,0,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,34),(⟨2,9,true⟩,35),(⟨2,10,false⟩,35)],.palette #[4,15,4,15,4,5,6,15,15,15,6,11,6,13,15,15],.pivot 0 [(⟨0,4,false⟩,12)],.pivot 1 [(⟨1,3,false⟩,31)]]
private def groups : List PartitionJobs := [(c37,[((.cut 0),0)]),(c38,[((.cut 0),0)]),(c39,[((.cut 0),4)]),(c40,[((.cut 0),0)]),(c41,[((.cut 0),5)]),(c42,[((.cut 0),5)]),(c43,[((.cut 0),6)]),(c44,[((.cut 0),7)]),(c45,[((.cut 0),6)]),(c46,[((.cut 0),6)]),(c47,[((.cut 1),8),((.cut 13),9),((.cut 3),10),(.anchor,22),(.half,23)]),(c48,[((.cut 0),24)]),(c49,[((.cut 0),24)]),(c50,[((.cut 0),27)]),(c51,[((.cut 0),28)]),(c52,[((.cut 0),14)]),(c53,[((.cut 0),30)]),(c55,[((.cut 0),24)]),(c56,[((.cut 0),14)]),(c57,[((.cut 0),14)]),(c58,[((.cut 0),31)]),(c59,[((.cut 0),32)]),(c60,[((.cut 0),33)]),(c61,[((.cut 0),11)]),(c62,[((.cut 1),33),((.cut 13),24),((.cut 3),24),(.anchor,36),(.half,0)]),(c63,[((.cut 0),32)]),(c64,[((.cut 0),11)]),(c65,[((.cut 0),37)]),(c66,[((.cut 0),0)]),(c67,[((.cut 0),0)]),(c68,[((.cut 0),38)]),(c69,[((.cut 0),39)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT37To69
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.ZEGT37To69.rejects
