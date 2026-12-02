import PolygonDissection.ExteriorHeavyParts.S2P0L80Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.ZEGT0To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
def c1 : List Block := [⟨642,1,2499⟩,⟨10581,1,26367⟩,⟨245768,2,24588⟩]
def c2 : List Block := [⟨642,1,2499⟩,⟨16392,2,208908⟩,⟨239957,1,210687⟩]
def c3 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨223581,1,22259⟩]
def c4 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
def c5 : List Block := [⟨642,1,2499⟩,⟨73736,2,122892⟩,⟨182613,1,124671⟩]
def c6 : List Block := [⟨642,1,2499⟩,⟨76117,1,124671⟩,⟨180232,2,122892⟩]
def c7 : List Block := [⟨642,1,2499⟩,⟨92509,1,186099⟩,⟨163840,2,184320⟩]
def c8 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
def c9 : List Block := [⟨1154,1,2883⟩,⟨10581,1,26367⟩,⟨245768,2,24588⟩]
def c10 : List Block := [⟨1154,1,2883⟩,⟨16392,2,208908⟩,⟨239957,1,210687⟩]
def c11 : List Block := [⟨1154,1,2883⟩,⟨32768,2,20480⟩,⟨223581,1,22259⟩]
def c12 : List Block := [⟨1154,1,2883⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
def c13 : List Block := [⟨1154,1,2883⟩,⟨73736,2,122892⟩,⟨182613,1,124671⟩]
def c14 : List Block := [⟨1154,1,2883⟩,⟨76117,1,124671⟩,⟨180232,2,122892⟩]
def c15 : List Block := [⟨1154,1,2883⟩,⟨92509,1,186099⟩,⟨163840,2,184320⟩]
def c16 : List Block := [⟨8194,2,24579⟩,⟨65536,2,98304⟩,⟨182613,1,124671⟩]
def c17 : List Block := [⟨8194,2,24579⟩,⟨66184,1,100812⟩,⟨182613,1,124671⟩]
def c18 : List Block := [⟨8194,2,24579⟩,⟨66696,1,101196⟩,⟨182613,1,124671⟩]
def c19 : List Block := [⟨10581,1,26367⟩,⟨65536,2,98304⟩,⟨180226,2,122883⟩]
def c20 : List Block := [⟨10581,1,26367⟩,⟨65536,2,98304⟩,⟨180874,1,125391⟩]
def c21 : List Block := [⟨10581,1,26367⟩,⟨65536,2,98304⟩,⟨181386,1,125775⟩]
def c22 : List Block := [⟨16386,2,208899⟩,⟨76117,1,124671⟩,⟨163840,2,184320⟩]
def c23 : List Block := [⟨16386,2,208899⟩,⟨76117,1,124671⟩,⟨164488,1,186828⟩]
def c24 : List Block := [⟨16386,2,208899⟩,⟨76117,1,124671⟩,⟨165000,1,187212⟩]
def c25 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨163840,2,184320⟩]
def c26 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨164488,1,186828⟩]
def c27 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨165000,1,187212⟩]
def c28 : List Block := [⟨642,1,2499⟩,⟨92245,1,185919⟩]
def c29 : List Block := [⟨642,1,2499⟩,⟨125013,1,165439⟩]
def c30 : List Block := [⟨642,1,2499⟩,⟨223317,1,22079⟩]
def c31 : List Block := [⟨906,1,2319⟩,⟨92245,1,185919⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.palette #[11,10,11,3,11,12,6,10,11,12,10,11,12,13,17,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8240⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8204⟩,.dual ⟨#[-1,0,0,1,-1,0,1,-1,-1],0⟩,.palette #[11,10,11,3,11,12,6,10,11,12,10,11,12,17,14,17,17,17],.palette #[11,10,11,11,11,12,6,10,11,12,10,11,12,17,17,15,17,17],.palette #[11,10,11,11,11,12,6,10,11,12,10,11,12,13,13,13,16,13],.palette #[11,10,11,3,11,12,6,10,11,12,10,11,12,16,17,17,16,17],.palette #[11,10,11,11,11,12,6,10,11,12,10,11,12,16,16,17,16,17],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,13),(⟨5,9,false⟩,13)],.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.palette #[17,13,17,16,17,5,6,10,11,12,10,11,12,13,17,17,16,17],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,4,2,0,3,2,0,3,0,1,5,5,0],.pivot 15 [(⟨2,15,true⟩,17),(⟨3,15,false⟩,18),(⟨6,15,false⟩,19),(⟨9,15,false⟩,19),(⟨14,15,false⟩,20)],.palette #[16,14,16,17,16,5,6,10,11,12,10,11,12,16,14,17,16,17],.palette #[0,1,0,2,0,3,4,2,0,3,2,0,3,0,1,5,0,5],.pivot 15 [(⟨2,15,false⟩,17),(⟨3,15,true⟩,18),(⟨6,15,true⟩,19),(⟨9,15,true⟩,19),(⟨14,15,true⟩,23)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,-1,-1],0⟩,.pivot 12 [(⟨2,12,false⟩,17),(⟨3,12,true⟩,18),(⟨6,12,true⟩,26),(⟨9,12,true⟩,26)],.pivot 12 [(⟨2,12,false⟩,17),(⟨3,12,true⟩,18),(⟨6,12,true⟩,19),(⟨9,12,true⟩,19)],.pivot 4 [(⟨4,5,true⟩,27),(⟨4,7,false⟩,28),(⟨4,10,false⟩,28)],.pivot 13 [(⟨0,13,true⟩,29),(⟨1,13,false⟩,29)],.palette #[16,3,16,3,16,17,6,9,9,9,17,16,17,16,16,17,16,17]]
private def groups : List PartitionJobs := [(c0,[((.cut 0),0)]),(c1,[((.cut 0),0)]),(c2,[((.cut 0),0)]),(c3,[((.cut 0),0)]),(c4,[((.cut 0),0)]),(c5,[((.cut 0),0)]),(c6,[((.cut 0),0)]),(c7,[((.cut 0),0)]),(c8,[((.cut 1),0),((.cut 13),0),((.cut 3),1),(.anchor,2),(.half,3)]),(c9,[((.cut 1),4),((.cut 13),0),((.cut 3),5),(.anchor,2),(.half,3)]),(c10,[((.cut 1),6),((.cut 13),0),((.cut 3),7),(.anchor,2),(.half,3)]),(c11,[((.cut 1),6),((.cut 13),0),((.cut 3),8),(.anchor,2),(.half,3)]),(c12,[((.cut 1),6),((.cut 13),0),((.cut 3),9),(.anchor,2),(.half,3)]),(c13,[((.cut 1),6),((.cut 13),0),((.cut 3),10),(.anchor,2),(.half,3)]),(c14,[((.cut 1),6),((.cut 13),0),((.cut 3),10),(.anchor,2),(.half,3)]),(c15,[((.cut 1),0),((.cut 13),0),((.cut 3),11),(.anchor,2),(.half,3)]),(c16,[((.cut 0),12)]),(c17,[((.cut 0),14)]),(c18,[((.cut 1),15),((.cut 13),16),((.cut 3),12),(.anchor,2),(.half,21)]),(c19,[((.cut 0),12)]),(c20,[((.cut 0),12)]),(c21,[((.cut 0),12)]),(c22,[((.cut 0),12)]),(c23,[((.cut 0),14)]),(c24,[((.cut 1),15),((.cut 13),22),((.cut 3),12),(.anchor,2),(.half,24)]),(c25,[((.cut 0),25)]),(c26,[((.cut 0),14)]),(c27,[((.cut 0),30)]),(c28,[((.cut 0),0)]),(c29,[((.cut 0),0)]),(c30,[((.cut 0),0)]),(c31,[((.cut 0),31)])]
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.ZEGT0To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.ZEGT0To31.rejects
