import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT0To55
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨13408,1,225072⟩,⟨49429,1,110847⟩]
def c1 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨49429,1,110847⟩,⟨136256,1,192256⟩]
def c2 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨49429,1,110847⟩,⟨201760,1,188208⟩]
def c4 : List Block := [⟨704,1,27072⟩,⟨2050,2,1539⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩]
def c6 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨18453,1,1599⟩,⟨229640,2,221388⟩]
def c10 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨51509,1,112335⟩]
def c12 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨51509,1,112335⟩,⟨196608,2,184320⟩]
def c17 : List Block := [⟨2050,2,1539⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨164832,1,219440⟩]
def c19 : List Block := [⟨2050,2,1539⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨131776,1,190912⟩]
def c20 : List Block := [⟨2050,2,1539⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨197280,1,186864⟩]
def c34 : List Block := [⟨258,2,98499⟩,⟨648,1,2508⟩,⟨253973,1,122943⟩]
def c35 : List Block := [⟨258,2,98499⟩,⟨704,1,27072⟩,⟨18453,1,1599⟩]
def c36 : List Block := [⟨258,2,98499⟩,⟨704,1,27072⟩,⟨253973,1,122943⟩]
def c37 : List Block := [⟨258,2,98499⟩,⟨2728,1,4092⟩,⟨253973,1,122943⟩]
def c38 : List Block := [⟨258,2,98499⟩,⟨2760,1,28620⟩,⟨253973,1,122943⟩]
def c39 : List Block := [⟨258,2,98499⟩,⟨9416,1,224076⟩,⟨51221,1,13887⟩]
def c40 : List Block := [⟨258,2,98499⟩,⟨42152,1,211836⟩,⟨83989,1,22079⟩]
def c41 : List Block := [⟨258,2,98499⟩,⟨51221,1,13887⟩,⟨204864,2,110592⟩]
def c42 : List Block := [⟨258,2,98499⟩,⟨51221,1,13887⟩,⟨205512,1,113100⟩]
def c43 : List Block := [⟨258,2,98499⟩,⟨51221,1,13887⟩,⟨209992,1,114444⟩]
def c44 : List Block := [⟨320,2,123072⟩,⟨642,1,2499⟩,⟨59421,1,210483⟩]
def c45 : List Block := [⟨320,2,123072⟩,⟨642,1,2499⟩,⟨182293,1,177727⟩]
def c46 : List Block := [⟨320,2,123072⟩,⟨5122,1,3843⟩,⟨57365,1,208959⟩]
def c47 : List Block := [⟨320,2,123072⟩,⟨7178,1,2319⟩,⟨57365,1,208959⟩]
def c48 : List Block := [⟨320,2,123072⟩,⟨9354,1,199503⟩,⟨182293,1,177727⟩]
def c49 : List Block := [⟨320,2,123072⟩,⟨33922,1,15171⟩,⟨92189,1,218675⟩]
def c50 : List Block := [⟨320,2,123072⟩,⟨33922,1,15171⟩,⟨215061,1,185919⟩]
def c51 : List Block := [⟨320,2,123072⟩,⟨41610,1,211407⟩,⟨215061,1,185919⟩]
def c52 : List Block := [⟨320,2,123072⟩,⟨57365,1,208959⟩,⟨201730,1,188163⟩]
def c53 : List Block := [⟨320,2,123072⟩,⟨57365,1,208959⟩,⟨203786,1,186639⟩]
def c54 : List Block := [⟨320,2,123072⟩,⟨59415,1,210492⟩,⟨132232,1,166732⟩]
def c55 : List Block := [⟨320,2,123072⟩,⟨59415,1,210492⟩,⟨197256,1,186828⟩]
def covers := [c0,c1,c2,c4,c6,c10,c12,c17,c19,c20,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,2),(⟨5,9,false⟩,2)],.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16576⟩,.palette #[13,8,13,5,13,5,6,11,8,11,12,11,12,13,14,13,13,13],.palette #[13,8,13,6,13,5,6,11,8,11,12,11,12,13,14,13,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],64⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[4,1,4,5,4,5,17,13,8,17,13,16,17,13,14,13,16,17],.pivot 4 [(⟨4,12,true⟩,10)],.dual ⟨#[0,1,-1,1,-1,1,-1,-1,-1],64⟩,.pivot 3 [(⟨3,9,false⟩,13),(⟨3,12,false⟩,14)],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],16387⟩,.palette #[13,3,13,3,13,17,6,17,6,17,12,12,12,13,14,13,17,17],.palette #[4,3,4,3,4,5,6,13,6,16,13,17,16,13,14,17,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,0,1,2,3,4,1,4,3,1,2,3,1,5,0,3,0],.palette #[0,1,0,1,0,2,3,4,3,2,4,0,2,4,5,0,2,0],.pivot 9 [(⟨0,9,true⟩,20),(⟨1,9,false⟩,20),(⟨2,9,true⟩,21),(⟨3,9,false⟩,22),(⟨9,17,true⟩,23)],.palette #[0,1,2,1,2,3,4,1,4,3,1,0,3,1,5,2,3,2],.pivot 9 [(⟨0,9,true⟩,25),(⟨1,9,false⟩,20),(⟨2,9,true⟩,21),(⟨3,9,false⟩,21),(⟨9,17,true⟩,23)],.pivot 4 [(⟨4,10,false⟩,24),(⟨4,12,false⟩,26)],.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,20),(⟨2,10,false⟩,29),(⟨2,17,false⟩,20)],.palette #[0,1,2,3,2,3,4,1,4,3,1,0,3,3,5,1,2,2],.palette #[0,1,0,2,0,2,3,1,3,4,1,0,4,4,5,1,0,0],.pivot 10 [(⟨2,10,false⟩,29),(⟨3,10,true⟩,29),(⟨4,10,false⟩,20),(⟨5,10,true⟩,31),(⟨10,17,false⟩,32)],.pivot 3 [(⟨3,5,false⟩,30),(⟨3,10,true⟩,29),(⟨3,17,true⟩,33)],.palette #[0,1,2,3,0,3,4,1,4,3,1,2,3,3,5,1,0,0],.pivot 10 [(⟨2,10,false⟩,35),(⟨3,10,true⟩,29),(⟨4,10,false⟩,20),(⟨5,10,true⟩,20),(⟨10,17,false⟩,32)],.pivot 3 [(⟨3,5,false⟩,30),(⟨3,10,true⟩,29),(⟨3,17,true⟩,36)],.pivot 0 [(⟨0,9,true⟩,34),(⟨0,12,true⟩,37)],.palette #[13,17,13,5,13,5,8,11,8,11,12,11,12,13,14,13,17,17],.palette #[13,17,13,17,13,5,8,9,8,9,12,12,12,13,14,13,17,17],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 2 [(⟨2,12,false⟩,3),(⟨2,17,true⟩,3)]]
private def groups : List PartitionJobs := [(c0,[((.cut 0),0)]),(c1,[((.cut 0),0)]),(c2,[((.cut 0),0)]),(c4,[((.cut 0),1)]),(c6,[((.cut 0),3)]),(c10,[((.cut 0),4)]),(c12,[((.cut 0),4)]),(c17,[((.cut 0),1)]),(c19,[((.cut 0),1)]),(c20,[((.cut 0),1)]),(c34,[((.cut 0),1)]),(c35,[((.cut 0),5)]),(c36,[((.cut 0),6)]),(c37,[((.cut 0),7)]),(c38,[((.cut 0),8)]),(c39,[((.cut 1),1),((.cut 13),9),((.cut 3),9),(.anchor,10),(.half,11)]),(c40,[((.cut 1),12),((.cut 13),9),((.cut 3),9),(.anchor,15),(.half,11)]),(c41,[((.cut 0),5)]),(c42,[((.cut 0),3)]),(c43,[((.cut 0),16)]),(c44,[((.cut 0),0)]),(c45,[((.cut 0),0)]),(c46,[((.cut 0),11)]),(c47,[((.cut 0),17)]),(c48,[((.cut 1),18),((.cut 13),9),((.cut 3),9),(.anchor,19),(.half,27)]),(c49,[((.cut 1),0),((.cut 13),9),((.cut 3),9),(.anchor,1),(.half,28)]),(c50,[((.cut 1),0),((.cut 13),9),((.cut 3),9),(.anchor,19),(.half,38)]),(c51,[((.cut 0),3)]),(c52,[((.cut 0),39)]),(c53,[((.cut 0),40)]),(c54,[((.cut 1),1),((.cut 13),9),((.cut 3),9),(.anchor,0),(.half,41)]),(c55,[((.cut 0),42)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT0To55
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT0To55.rejects
