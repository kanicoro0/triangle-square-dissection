import PolygonDissection.ExteriorHeavyParts.S2P0L9Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.ZEGT3To32
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c3 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
def c4 : List Block := [⟨642,1,2499⟩,⟨16392,2,217100⟩,⟨108885,1,218879⟩]
def c5 : List Block := [⟨642,1,2499⟩,⟨32768,2,98304⟩,⟨92509,1,100083⟩]
def c6 : List Block := [⟨642,1,2499⟩,⟨40968,2,122892⟩,⟨84309,1,124671⟩]
def c7 : List Block := [⟨906,1,14607⟩,⟨32768,2,98304⟩,⟨92245,1,112191⟩]
def c11 : List Block := [⟨1154,1,2883⟩,⟨40968,2,122892⟩,⟨84309,1,124671⟩]
def c12 : List Block := [⟨8194,2,24579⟩,⟨32768,2,98304⟩,⟨84309,1,124671⟩]
def c13 : List Block := [⟨8194,2,24579⟩,⟨33416,1,100812⟩,⟨84309,1,124671⟩]
def c14 : List Block := [⟨8194,2,24579⟩,⟨33928,1,101196⟩,⟨84309,1,124671⟩]
def c15 : List Block := [⟨8194,2,24579⟩,⟨37896,1,102156⟩,⟨84309,1,124671⟩]
def c16 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩]
def c17 : List Block := [⟨642,1,2499⟩,⟨125013,1,13887⟩]
def c19 : List Block := [⟨906,1,14607⟩,⟨125013,1,13887⟩]
def c20 : List Block := [⟨5122,1,3843⟩,⟨57685,1,164095⟩]
def c21 : List Block := [⟨5122,1,3843⟩,⟨123221,1,255⟩]
def c22 : List Block := [⟨7178,1,2319⟩,⟨57685,1,164095⟩]
def c23 : List Block := [⟨7178,1,2319⟩,⟨123221,1,255⟩]
def c27 : List Block := [⟨32768,2,98304⟩,⟨84309,1,124671⟩]
def c29 : List Block := [⟨33410,1,100803⟩,⟨92245,1,112191⟩]
def c30 : List Block := [⟨33674,1,112911⟩,⟨92245,1,112191⟩]
def c31 : List Block := [⟨37890,1,102147⟩,⟨90453,1,98559⟩]
def c32 : List Block := [⟨39946,1,100623⟩,⟨90453,1,98559⟩]
def covers := [c3,c4,c5,c6,c7,c11,c12,c13,c14,c15,c16,c17,c19,c20,c21,c22,c23,c27,c29,c30,c31,c32]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.pivot 14 [(⟨13,14,true⟩,3),(⟨14,15,true⟩,3)],.pivot 0 [(⟨0,6,true⟩,4),(⟨0,9,true⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.palette #[16,13,16,15,16,5,6,10,16,12,10,16,12,13,16,15,16],.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨2,15,true⟩,10),(⟨3,15,false⟩,11),(⟨6,15,false⟩,12),(⟨9,15,false⟩,12)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,14),(⟨5,6,false⟩,14)],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[15,3,15,3,15,16,6,16,15,16,12,12,12,15,15,15,16],.palette #[16,3,16,3,16,9,6,9,16,9,12,12,12,16,16,16,16],.palette #[16,15,16,12,16,12,6,9,12,9,12,16,12,16,16,15,16],.palette #[16,15,16,11,16,11,6,11,16,11,12,11,12,16,16,15,16],.palette #[16,15,16,15,16,9,6,9,16,9,12,12,12,16,16,15,16]]
private def groups : List PartitionJobs := [(c3,[((.cut 0),0)]),(c4,[((.cut 0),0)]),(c5,[((.cut 0),0)]),(c6,[((.cut 0),0)]),(c7,[((.cut 0),2)]),(c11,[((.cut 1),0),((.cut 13),0),((.cut 3),5),(.anchor,6),(.half,7)]),(c12,[((.cut 0),3)]),(c13,[((.cut 0),2)]),(c14,[((.cut 1),8),((.cut 13),9),((.cut 3),3),(.anchor,6),(.half,13)]),(c15,[((.cut 0),15)]),(c16,[((.cut 0),0)]),(c17,[((.cut 0),0)]),(c19,[((.cut 0),2)]),(c20,[((.cut 0),16)]),(c21,[((.cut 0),16)]),(c22,[((.cut 0),17)]),(c23,[((.cut 0),18)]),(c27,[((.cut 0),3)]),(c29,[((.cut 0),19)]),(c30,[((.cut 0),2)]),(c31,[((.cut 0),20)]),(c32,[((.cut 0),21)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t3 : RejectedPartition record.model := ⟨c3,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t5 : RejectedPartition record.model := ⟨c5,rejects _ (by decide +kernel)⟩
def t6 : RejectedPartition record.model := ⟨c6,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t11 : RejectedPartition record.model := ⟨c11,rejects _ (by decide +kernel)⟩
def t12 : RejectedPartition record.model := ⟨c12,rejects _ (by decide +kernel)⟩
def t13 : RejectedPartition record.model := ⟨c13,rejects _ (by decide +kernel)⟩
def t14 : RejectedPartition record.model := ⟨c14,rejects _ (by decide +kernel)⟩
def t15 : RejectedPartition record.model := ⟨c15,rejects _ (by decide +kernel)⟩
def t16 : RejectedPartition record.model := ⟨c16,rejects _ (by decide +kernel)⟩
def t17 : RejectedPartition record.model := ⟨c17,rejects _ (by decide +kernel)⟩
def t19 : RejectedPartition record.model := ⟨c19,rejects _ (by decide +kernel)⟩
def t20 : RejectedPartition record.model := ⟨c20,rejects _ (by decide +kernel)⟩
def t21 : RejectedPartition record.model := ⟨c21,rejects _ (by decide +kernel)⟩
def t22 : RejectedPartition record.model := ⟨c22,rejects _ (by decide +kernel)⟩
def t23 : RejectedPartition record.model := ⟨c23,rejects _ (by decide +kernel)⟩
def t27 : RejectedPartition record.model := ⟨c27,rejects _ (by decide +kernel)⟩
def t29 : RejectedPartition record.model := ⟨c29,rejects _ (by decide +kernel)⟩
def t30 : RejectedPartition record.model := ⟨c30,rejects _ (by decide +kernel)⟩
def t31 : RejectedPartition record.model := ⟨c31,rejects _ (by decide +kernel)⟩
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.ZEGT3To32
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.ZEGT3To32.rejects
