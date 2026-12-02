import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT0To48
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,99903⟩,⟨5128,1,3852⟩]
def c2 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨18453,1,112191⟩]
def c3 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,112191⟩,⟨66240,1,190912⟩]
def c4 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,112191⟩,⟨98976,1,186864⟩]
def c10 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨18741,1,112335⟩]
def c12 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,112335⟩,⟨98304,2,184320⟩]
def c17 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,99903⟩]
def c18 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨18453,1,112191⟩]
def c20 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨17032,1,14796⟩]
def c21 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨90824,1,121292⟩]
def c22 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨123560,1,125436⟩]
def c23 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨123592,1,100812⟩]
def c25 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨41640,1,219644⟩]
def c28 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨107208,1,113100⟩]
def c29 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨2069,1,99903⟩]
def c32 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨123530,1,125391⟩]
def c33 : List Block := [⟨642,1,2499⟩,⟨2069,1,99903⟩,⟨16384,2,12288⟩]
def c34 : List Block := [⟨642,1,2499⟩,⟨2069,1,99903⟩,⟨90440,2,118988⟩]
def c35 : List Block := [⟨642,1,2499⟩,⟨2069,1,99903⟩,⟨122888,2,122892⟩]
def c36 : List Block := [⟨642,1,2499⟩,⟨2069,1,99903⟩,⟨123208,2,98508⟩]
def c37 : List Block := [⟨642,1,2499⟩,⟨2389,1,124671⟩,⟨122888,2,122892⟩]
def c38 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨117077,1,198399⟩]
def c39 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨18453,1,112191⟩]
def c40 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨18717,1,112371⟩]
def c41 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨117021,1,222963⟩]
def c42 : List Block := [⟨642,1,2499⟩,⟨8520,2,221388⟩,⟨18453,1,112191⟩]
def c43 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨40968,2,217100⟩]
def c44 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨41256,2,217340⟩]
def c45 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨65856,2,188608⟩]
def c46 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨98304,2,184320⟩]
def c47 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨98568,2,184524⟩]
def c48 : List Block := [⟨642,1,2499⟩,⟨18453,1,112191⟩,⟨106560,2,110592⟩]
def covers := [c0,c2,c3,c4,c10,c12,c17,c18,c20,c21,c22,c23,c25,c28,c29,c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,0,1,0,0,0],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,2),(⟨5,9,false⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.palette #[11,1,11,13,11,12,13,9,8,9,12,11,12,13,13,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.pivot 13 [(⟨9,13,false⟩,6),(⟨10,13,true⟩,4),(⟨13,15,true⟩,4)],.palette #[14,1,14,13,14,12,13,9,8,9,12,14,12,13,14,13,13],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c0,[((.cut 0),0)]),(c2,[((.cut 0),0)]),(c3,[((.cut 0),0)]),(c4,[((.cut 0),0)]),(c10,[((.cut 0),1)]),(c12,[((.cut 0),1)]),(c17,[((.cut 0),0)]),(c18,[((.cut 0),0)]),(c20,[((.cut 0),0)]),(c21,[((.cut 0),3)]),(c22,[((.cut 0),4)]),(c23,[((.cut 0),5)]),(c25,[((.cut 0),7)]),(c28,[((.cut 0),8)]),(c29,[((.cut 0),9)]),(c32,[((.cut 0),3)]),(c33,[((.cut 0),9)]),(c34,[((.cut 0),9)]),(c35,[((.cut 0),9)]),(c36,[((.cut 0),9)]),(c37,[((.cut 0),10)]),(c38,[((.cut 0),10)]),(c39,[((.cut 0),9)]),(c40,[((.cut 0),10)]),(c41,[((.cut 0),10)]),(c42,[((.cut 0),9)]),(c43,[((.cut 0),9)]),(c44,[((.cut 0),9)]),(c45,[((.cut 0),9)]),(c46,[((.cut 0),9)]),(c47,[((.cut 0),9)]),(c48,[((.cut 0),9)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t0 : RejectedPartition record.model := ⟨c0,rejects _ (by decide +kernel)⟩
def t2 : RejectedPartition record.model := ⟨c2,rejects _ (by decide +kernel)⟩
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t10 : RejectedPartition record.model := ⟨c10,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t18 : RejectedPartition record.model := ⟨c18,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t25 : RejectedPartition record.model := ⟨c25,rejects _ (by decide +kernel)⟩
def t28 : RejectedPartition record.model := ⟨c28,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT0To48
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.ZEGT0To48.rejects
