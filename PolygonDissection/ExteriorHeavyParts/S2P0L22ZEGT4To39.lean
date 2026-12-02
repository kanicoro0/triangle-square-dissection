import PolygonDissection.ExteriorHeavyParts.S2P0L22Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGT4To39
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c4 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
def c5 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨239957,1,198399⟩]
def c6 : List Block := [⟨642,1,2499⟩,⟨18773,1,210687⟩,⟨237576,2,208908⟩]
def c7 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨65800,2,110796⟩]
def c8 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨98304,2,118784⟩]
def c9 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨229640,2,221388⟩]
def c10 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨223581,1,22259⟩]
def c11 : List Block := [⟨642,1,2499⟩,⟨49160,2,217100⟩,⟨207189,1,218879⟩]
def c12 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
def c13 : List Block := [⟨642,1,2499⟩,⟨73736,2,122892⟩,⟨182613,1,124671⟩]
def c14 : List Block := [⟨642,1,2499⟩,⟨92509,1,186099⟩,⟨163840,2,184320⟩]
def c15 : List Block := [⟨906,1,14607⟩,⟨65536,2,98304⟩,⟨190549,1,112191⟩]
def c18 : List Block := [⟨1154,1,2883⟩,⟨18773,1,210687⟩,⟨237576,2,208908⟩]
def c19 : List Block := [⟨1154,1,2883⟩,⟨32768,2,20480⟩,⟨223581,1,22259⟩]
def c21 : List Block := [⟨1154,1,2883⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
def c22 : List Block := [⟨1154,1,2883⟩,⟨73736,2,122892⟩,⟨182613,1,124671⟩]
def c24 : List Block := [⟨8194,2,24579⟩,⟨65536,2,98304⟩,⟨182613,1,124671⟩]
def c25 : List Block := [⟨8194,2,24579⟩,⟨66184,1,100812⟩,⟨182613,1,124671⟩]
def c26 : List Block := [⟨8194,2,24579⟩,⟨66696,1,101196⟩,⟨182613,1,124671⟩]
def c27 : List Block := [⟨8194,2,24579⟩,⟨70664,1,102156⟩,⟨182613,1,124671⟩]
def c28 : List Block := [⟨16386,2,196611⟩,⟨32768,2,20480⟩,⟨207189,1,218879⟩]
def c29 : List Block := [⟨16386,2,196611⟩,⟨33416,1,22988⟩,⟨207189,1,218879⟩]
def c30 : List Block := [⟨16386,2,196611⟩,⟨33928,1,23372⟩,⟨207189,1,218879⟩]
def c31 : List Block := [⟨16386,2,196611⟩,⟨37896,1,24332⟩,⟨207189,1,218879⟩]
def c32 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨163840,2,184320⟩]
def c33 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨164488,1,186828⟩]
def c34 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨165000,1,187212⟩]
def c35 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨168968,1,188172⟩]
def c36 : List Block := [⟨26709,1,222783⟩,⟨33922,1,23363⟩,⟨65800,2,110796⟩]
def c37 : List Block := [⟨26709,1,222783⟩,⟨65794,2,110787⟩,⟨132232,1,166732⟩]
def c38 : List Block := [⟨26709,1,222783⟩,⟨65794,2,110787⟩,⟨164488,1,186828⟩]
def c39 : List Block := [⟨26709,1,222783⟩,⟨66442,1,112911⟩,⟨163840,2,184320⟩]
def covers := [c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c18,c19,c21,c22,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37,c38,c39]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.pivot 15 [(⟨13,15,false⟩,6),(⟨13,15,true⟩,6),(⟨15,16,false⟩,3),(⟨15,17,false⟩,3)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1,-1],0⟩,.pivot 4 [(⟨4,5,true⟩,7),(⟨4,7,false⟩,8),(⟨4,10,false⟩,8)],.pivot 0 [(⟨0,6,true⟩,9),(⟨0,9,true⟩,9)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],131084⟩,.pivot 12 [(⟨12,13,false⟩,11),(⟨12,14,false⟩,3),(⟨12,17,false⟩,3),(⟨12,17,true⟩,3)],.pivot 4 [(⟨4,5,true⟩,12),(⟨4,7,false⟩,8),(⟨4,10,false⟩,8)],.pivot 0 [(⟨0,6,true⟩,13),(⟨0,9,true⟩,13)],.pivot 13 [(⟨13,14,true⟩,3),(⟨13,15,false⟩,6),(⟨13,16,true⟩,3)],.pivot 4 [(⟨4,5,true⟩,15),(⟨4,7,false⟩,8),(⟨4,10,false⟩,8)],.pivot 0 [(⟨0,6,true⟩,16),(⟨0,9,true⟩,16)],.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.palette #[14,13,14,16,14,5,6,10,14,12,10,14,12,13,14,14,16,14],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨2,15,true⟩,20),(⟨3,15,false⟩,21),(⟨6,15,false⟩,22),(⟨9,15,false⟩,22)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,24),(⟨5,6,false⟩,24)],.pivot 6 [(⟨3,6,false⟩,2),(⟨6,14,false⟩,2)],.pivot 6 [(⟨2,6,true⟩,2),(⟨6,14,false⟩,2)],.pivot 12 [(⟨2,12,false⟩,26),(⟨3,12,true⟩,27)],.palette #[17,14,17,15,17,5,6,10,17,12,10,17,12,17,14,15,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[0,1,0,2,0,3,4,2,0,3,2,0,3,1,0,5,1,5],.pivot 12 [(⟨2,12,false⟩,20),(⟨3,12,true⟩,21),(⟨9,12,true⟩,22),(⟨12,17,true⟩,31)],.palette #[14,16,14,17,14,5,6,10,14,12,10,14,12,16,14,17,16,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],131120⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],131084⟩,.pivot 2 [(⟨2,14,true⟩,2),(⟨2,17,true⟩,2)]]
private def groups : List PartitionJobs := [(c4,[((.cut 0),0)]),(c5,[((.cut 0),0)]),(c6,[((.cut 0),0)]),(c7,[((.cut 0),0)]),(c8,[((.cut 0),0)]),(c9,[((.cut 0),0)]),(c10,[((.cut 0),0)]),(c11,[((.cut 0),0)]),(c12,[((.cut 0),0)]),(c13,[((.cut 0),0)]),(c14,[((.cut 0),0)]),(c15,[((.cut 0),2)]),(c18,[((.cut 1),0),((.cut 13),0),((.cut 3),3),(.anchor,4),(.half,5)]),(c19,[((.cut 1),0),((.cut 13),0),((.cut 3),10),(.anchor,4),(.half,5)]),(c21,[((.cut 1),0),((.cut 13),0),((.cut 3),14),(.anchor,4),(.half,5)]),(c22,[((.cut 1),0),((.cut 13),0),((.cut 3),17),(.anchor,4),(.half,5)]),(c24,[((.cut 0),3)]),(c25,[((.cut 0),2)]),(c26,[((.cut 1),18),((.cut 13),19),((.cut 3),3),(.anchor,4),(.half,23)]),(c27,[((.cut 0),25)]),(c28,[((.cut 0),6)]),(c29,[((.cut 0),28)]),(c30,[((.cut 1),18),((.cut 13),29),((.cut 3),30),(.anchor,4),(.half,32)]),(c31,[((.cut 0),25)]),(c32,[((.cut 0),3)]),(c33,[((.cut 0),2)]),(c34,[((.cut 1),18),((.cut 13),33),((.cut 3),3),(.anchor,4),(.half,32)]),(c35,[((.cut 0),25)]),(c36,[((.cut 1),0),((.cut 13),34),((.cut 3),35),(.anchor,4),(.half,22)]),(c37,[((.cut 1),18),((.cut 13),35),((.cut 3),3),(.anchor,4),(.half,22)]),(c38,[((.cut 0),36)]),(c39,[((.cut 0),2)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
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
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t24 : RejectedPartition record.model := ⟨c24,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t26 : RejectedPartition record.model := ⟨c26,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGT4To39
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGT4To39.rejects
