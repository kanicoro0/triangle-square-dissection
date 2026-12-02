import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩,⟨230024,1,223692⟩]
def c1 : List Block := [⟨642,1,2499⟩,⟨10581,1,26367⟩]
def c2 : List Block := [⟨642,1,2499⟩,⟨24917,1,221439⟩]
def c3 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩]
def c4 : List Block := [⟨642,1,2499⟩,⟨59477,1,185919⟩]
def c5 : List Block := [⟨642,1,2499⟩,⟨84309,1,218879⟩]
def c6 : List Block := [⟨642,1,2499⟩,⟨125013,1,165439⟩]
def c7 : List Block := [⟨642,1,2499⟩,⟨174421,1,218879⟩]
def c8 : List Block := [⟨642,1,2499⟩,⟨223317,1,112191⟩]
def c9 : List Block := [⟨642,1,2499⟩,⟨223581,1,112371⟩]
def c10 : List Block := [⟨642,1,2499⟩,⟨248149,1,26367⟩]
def c11 : List Block := [⟨906,1,2319⟩,⟨26709,1,222783⟩]
def c12 : List Block := [⟨906,1,2319⟩,⟨59477,1,185919⟩]
def c13 : List Block := [⟨906,1,2319⟩,⟨125013,1,165439⟩]
def c14 : List Block := [⟨906,1,2319⟩,⟨223317,1,112191⟩]
def c15 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
def c16 : List Block := [⟨1154,1,2883⟩,⟨10581,1,26367⟩,⟨245768,2,24588⟩]
def c17 : List Block := [⟨1154,1,2883⟩,⟨32768,2,110592⟩,⟨223581,1,112371⟩]
def c18 : List Block := [⟨1154,1,2883⟩,⟨81928,2,217100⟩,⟨174421,1,218879⟩]
def c19 : List Block := [⟨1154,1,2883⟩,⟨84309,1,218879⟩,⟨172040,2,217100⟩]
def c20 : List Block := [⟨8194,2,24579⟩,⟨18773,1,198399⟩,⟨230024,1,223692⟩]
def c21 : List Block := [⟨8194,2,24579⟩,⟨18773,1,198399⟩,⟨230536,1,224076⟩]
def c22 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩,⟨131720,1,166348⟩]
def c23 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩,⟨132232,1,166732⟩]
def c24 : List Block := [⟨10581,1,26367⟩,⟨114690,2,188419⟩]
def c25 : List Block := [⟨10581,1,26367⟩,⟨115338,1,190927⟩,⟨131072,2,163840⟩]
def c26 : List Block := [⟨10581,1,26367⟩,⟨115850,1,191311⟩,⟨131072,2,163840⟩]
def c27 : List Block := [⟨10581,1,26367⟩,⟨229376,2,221184⟩]
def c28 : List Block := [⟨24917,1,221439⟩,⟨32768,2,110592⟩,⟨201730,1,188163⟩]
def c29 : List Block := [⟨24917,1,221439⟩,⟨32768,2,110592⟩,⟨203786,1,186639⟩]
def c30 : List Block := [⟨24917,1,221439⟩,⟨34818,2,112131⟩,⟨66696,1,23372⟩]
def c31 : List Block := [⟨24917,1,221439⟩,⟨34818,2,112131⟩,⟨201736,1,188172⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[14,1,14,17,14,12,6,9,8,9,12,14,12,14,14,17,17,17],.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.palette #[14,3,14,3,14,17,6,9,9,9,17,14,17,14,14,17,17,17],.palette #[14,3,14,3,14,17,6,9,9,9,17,14,17,14,14,14,17,17],.palette #[14,3,14,3,14,17,6,9,9,9,17,14,17,14,14,14,14,17],.palette #[14,3,14,3,14,15,6,9,9,9,15,14,15,14,14,15,14,14],.palette #[11,10,11,3,11,12,6,10,11,12,10,11,12,13,14,14,14,14],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.palette #[11,10,11,11,11,12,6,10,11,12,10,11,12,14,14,15,14,14],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],16384⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,13),(⟨5,9,false⟩,13)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[14,1,14,17,14,5,6,10,11,12,10,11,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],65539⟩,.palette #[14,13,14,17,14,5,6,10,11,12,10,11,12,13,14,14,14,17],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨2,15,false⟩,20),(⟨3,15,true⟩,21),(⟨6,15,true⟩,22),(⟨9,15,true⟩,22)],.palette #[14,17,14,11,14,11,6,11,14,11,12,11,12,14,14,15,17,17],.palette #[14,17,14,17,14,9,6,9,14,9,12,12,12,14,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,27),(⟨5,6,false⟩,27)],.pivot 2 [(⟨2,14,true⟩,28),(⟨2,17,true⟩,28)]]
private def groups : List PartitionJobs := [(c0,[((.cut 0),0)]),(c1,[((.cut 0),1)]),(c2,[((.cut 0),1)]),(c3,[((.cut 0),1)]),(c4,[((.cut 0),1)]),(c5,[((.cut 0),1)]),(c6,[((.cut 0),1)]),(c7,[((.cut 0),1)]),(c8,[((.cut 0),1)]),(c9,[((.cut 0),1)]),(c10,[((.cut 0),1)]),(c11,[((.cut 0),2)]),(c12,[((.cut 0),3)]),(c13,[((.cut 0),4)]),(c14,[((.cut 0),5)]),(c15,[((.cut 1),1),((.cut 13),1),((.cut 3),6),(.anchor,7),(.half,8)]),(c16,[((.cut 1),1),((.cut 13),1),((.cut 3),9),(.anchor,7),(.half,8)]),(c17,[((.cut 1),1),((.cut 13),1),((.cut 3),10),(.anchor,7),(.half,8)]),(c18,[((.cut 1),1),((.cut 13),1),((.cut 3),11),(.anchor,7),(.half,8)]),(c19,[((.cut 1),1),((.cut 13),1),((.cut 3),12),(.anchor,7),(.half,8)]),(c20,[((.cut 0),14)]),(c21,[((.cut 1),15),((.cut 13),16),((.cut 3),17),(.anchor,7),(.half,1)]),(c22,[((.cut 0),14)]),(c23,[((.cut 1),15),((.cut 13),18),((.cut 3),19),(.anchor,7),(.half,23)]),(c24,[((.cut 0),19)]),(c25,[((.cut 0),19)]),(c26,[((.cut 0),19)]),(c27,[((.cut 0),9)]),(c28,[((.cut 0),24)]),(c29,[((.cut 0),25)]),(c30,[((.cut 1),15),((.cut 13),26),((.cut 3),26),(.anchor,7),(.half,22)]),(c31,[((.cut 0),29)])]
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.HZEGT0To31.rejects
