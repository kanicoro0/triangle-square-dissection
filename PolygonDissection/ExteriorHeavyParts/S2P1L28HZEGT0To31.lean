import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,110787⟩,⟨1216,1,27456⟩,⟨116757,1,185919⟩]
def c1 : List Block := [⟨258,2,110787⟩,⟨7208,1,2364⟩,⟨57365,1,217151⟩]
def c2 : List Block := [⟨258,2,110787⟩,⟨8904,1,223692⟩,⟨116757,1,185919⟩]
def c3 : List Block := [⟨258,2,110787⟩,⟨9384,1,199548⟩,⟨116757,1,185919⟩]
def c4 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨33928,1,23372⟩]
def c5 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨66696,1,166732⟩]
def c6 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨98952,1,186828⟩]
def c7 : List Block := [⟨258,2,110787⟩,⟨57365,1,217151⟩,⟨70720,1,192256⟩]
def c8 : List Block := [⟨258,2,110787⟩,⟨57365,1,217151⟩,⟨72776,1,190732⟩]
def c9 : List Block := [⟨258,2,110787⟩,⟨59421,1,218675⟩,⟨66720,1,166768⟩]
def c10 : List Block := [⟨264,2,98508⟩,⟨704,1,27072⟩,⟨18453,1,1599⟩]
def c11 : List Block := [⟨264,2,98508⟩,⟨9378,1,211827⟩,⟨51221,1,22079⟩]
def c12 : List Block := [⟨320,2,123072⟩,⟨2728,1,4092⟩,⟨57365,1,217151⟩]
def c13 : List Block := [⟨320,2,123072⟩,⟨8842,1,211407⟩,⟨116757,1,185919⟩]
def c14 : List Block := [⟨320,2,123072⟩,⟨9384,1,199548⟩,⟨116757,1,185919⟩]
def c15 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨33928,1,23372⟩]
def c16 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨66696,1,166732⟩]
def c17 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨98952,1,186828⟩]
def c18 : List Block := [⟨320,2,123072⟩,⟨57365,1,217151⟩,⟨68234,1,180175⟩]
def c19 : List Block := [⟨320,2,123072⟩,⟨59421,1,218675⟩,⟨70658,1,179971⟩]
def c20 : List Block := [⟨642,1,14787⟩,⟨16661,1,98559⟩]
def c21 : List Block := [⟨642,1,14787⟩,⟨18453,1,1599⟩]
def c22 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩]
def c23 : List Block := [⟨642,1,14787⟩,⟨83989,1,165439⟩]
def c24 : List Block := [⟨642,1,14787⟩,⟨117077,1,210687⟩]
def c25 : List Block := [⟨642,1,14787⟩,⟨125013,1,112191⟩]
def c26 : List Block := [⟨648,1,2508⟩,⟨16661,1,98559⟩]
def c27 : List Block := [⟨648,1,2508⟩,⟨18453,1,1599⟩]
def c28 : List Block := [⟨648,1,2508⟩,⟨18711,1,112380⟩]
def c29 : List Block := [⟨648,1,2508⟩,⟨18773,1,124671⟩]
def c30 : List Block := [⟨648,1,2508⟩,⟨24597,1,196671⟩]
def c31 : List Block := [⟨648,1,2508⟩,⟨26647,1,210492⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[4,1,4,5,4,5,6,6,1,13,6,16,13,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],128⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,4,false⟩,3),(⟨2,10,false⟩,4),(⟨2,17,false⟩,3)],.palette #[0,1,2,3,2,3,4,4,1,3,4,0,3,3,5,0,2],.palette #[0,1,0,2,0,2,3,3,1,4,3,0,4,4,5,0,0],.pivot 10 [(⟨2,10,false⟩,4),(⟨3,10,true⟩,4),(⟨4,10,false⟩,3),(⟨5,10,true⟩,6),(⟨10,17,false⟩,7)],.pivot 3 [(⟨3,5,false⟩,5),(⟨3,10,true⟩,4),(⟨3,17,true⟩,8)],.palette #[0,1,2,3,0,3,4,4,1,3,4,2,3,3,5,2,0],.pivot 10 [(⟨2,10,false⟩,10),(⟨3,10,true⟩,4),(⟨4,10,false⟩,3),(⟨5,10,true⟩,3),(⟨10,17,false⟩,7)],.pivot 3 [(⟨3,5,false⟩,5),(⟨3,10,true⟩,4),(⟨3,17,true⟩,11)],.pivot 0 [(⟨0,12,true⟩,9),(⟨0,15,true⟩,12)],.palette #[13,1,13,5,13,5,16,16,1,16,12,12,12,13,14,13,16],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,15),(⟨5,9,false⟩,15)],.pivot 2 [(⟨2,14,false⟩,16),(⟨2,17,false⟩,16)],.palette #[4,1,4,5,4,5,6,13,1,6,13,16,6,13,14,16,16],.palette #[0,1,2,3,2,3,4,3,1,4,3,0,4,3,5,0,2],.palette #[0,1,0,2,0,2,3,4,1,3,4,0,3,4,5,0,0],.pivot 9 [(⟨2,9,true⟩,4),(⟨3,9,false⟩,4),(⟨4,9,true⟩,3),(⟨5,9,false⟩,19),(⟨9,17,true⟩,20)],.palette #[0,1,2,3,0,3,4,3,1,4,3,2,4,3,5,2,0],.pivot 9 [(⟨2,9,true⟩,22),(⟨3,9,false⟩,4),(⟨4,9,true⟩,3),(⟨5,9,false⟩,3),(⟨9,17,true⟩,20)],.pivot 0 [(⟨0,12,true⟩,21),(⟨0,15,true⟩,23)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 2 [(⟨2,14,true⟩,16),(⟨2,17,true⟩,16)],.palette #[13,8,13,5,13,5,16,11,8,11,12,11,12,13,14,13,16],.palette #[13,8,13,16,13,5,16,9,8,9,12,12,12,13,14,13,16],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[4,13,4,3,4,13,16,13,8,16,13,15,16,13,14,15,16],.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],64⟩,.palette #[13,16,13,5,13,5,8,11,8,11,12,11,12,13,14,13,16],.pivot 0 [(⟨0,2,false⟩,32),(⟨0,17,false⟩,16)],.pivot 1 [(⟨1,3,false⟩,36),(⟨1,17,true⟩,16)],.palette #[4,1,4,5,4,5,6,13,6,1,13,16,1,13,14,16,16],.pivot 2 [(⟨2,4,false⟩,3),(⟨2,9,true⟩,4),(⟨2,17,false⟩,3)],.pivot 4 [(⟨2,4,false⟩,3),(⟨4,9,true⟩,3)],.pivot 3 [(⟨3,5,false⟩,39),(⟨3,9,false⟩,4),(⟨3,17,true⟩,40)],.pivot 0 [(⟨0,10,false⟩,41),(⟨0,12,true⟩,41)],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 2 [(⟨2,12,false⟩,16),(⟨2,17,true⟩,16)],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],64⟩,.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],128⟩,.pivot 6 [(⟨6,7,true⟩,46),(⟨6,13,true⟩,46),(⟨6,15,true⟩,47)],.palette #[4,16,13,16,4,5,6,16,6,16,10,16,12,13,14,13,16],.dual ⟨#[-1,1,0,1,-1,1,-1,-1,-1],196619⟩,.pivot 1 [(⟨1,3,false⟩,50)],.pivot 0 [(⟨0,2,false⟩,48),(⟨0,3,true⟩,49),(⟨0,17,true⟩,51)],.palette #[4,16,13,16,4,5,6,16,6,16,12,16,12,13,14,13,16],.pivot 0 [(⟨0,2,false⟩,48),(⟨0,3,true⟩,53),(⟨0,17,true⟩,51)],.pivot 9 [(⟨8,9,true⟩,52),(⟨9,11,false⟩,54)],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.palette #[11,16,11,11,11,5,8,9,8,9,16,11,16,13,14,13,16],.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c0,[((.cut 1),0),((.cut 13),1),((.cut 3),1),(.anchor,2),(.half,13)]),(c1,[((.cut 0),14)]),(c2,[((.cut 0),17)]),(c3,[((.cut 1),18),((.cut 13),1),((.cut 3),1),(.anchor,2),(.half,24)]),(c4,[((.cut 1),25),((.cut 13),1),((.cut 3),1),(.anchor,2),(.half,26)]),(c5,[((.cut 1),25),((.cut 13),1),((.cut 3),1),(.anchor,2),(.half,26)]),(c6,[((.cut 0),27)]),(c7,[((.cut 0),28)]),(c8,[((.cut 0),29)]),(c9,[((.cut 1),30),((.cut 13),1),((.cut 3),1),(.anchor,25),(.half,31)]),(c10,[((.cut 0),32)]),(c11,[((.cut 1),33),((.cut 13),1),((.cut 3),1),(.anchor,34),(.half,25)]),(c12,[((.cut 0),35)]),(c13,[((.cut 0),37)]),(c14,[((.cut 1),38),((.cut 13),1),((.cut 3),1),(.anchor,2),(.half,42)]),(c15,[((.cut 1),25),((.cut 13),1),((.cut 3),1),(.anchor,43),(.half,44)]),(c16,[((.cut 1),25),((.cut 13),1),((.cut 3),1),(.anchor,43),(.half,44)]),(c17,[((.cut 0),45)]),(c18,[((.cut 0),55)]),(c19,[((.cut 1),43),((.cut 13),56),((.cut 3),57),(.anchor,25),(.half,30)]),(c20,[((.cut 0),43)]),(c21,[((.cut 0),43)]),(c22,[((.cut 0),43)]),(c23,[((.cut 0),43)]),(c24,[((.cut 0),43)]),(c25,[((.cut 0),43)]),(c26,[((.cut 0),58)]),(c27,[((.cut 0),25)]),(c28,[((.cut 0),58)]),(c29,[((.cut 0),58)]),(c30,[((.cut 0),25)]),(c31,[((.cut 0),25)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
def t9 : RejectedPartition record.model := ⟨c9,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.HZEGT0To31.rejects
