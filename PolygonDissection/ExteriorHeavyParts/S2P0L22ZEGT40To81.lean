import PolygonDissection.ExteriorHeavyParts.S2P0L22Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGT40To81
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c40 : List Block := [⟨642,1,2499⟩,⟨125013,1,177727⟩]
def c41 : List Block := [⟨642,1,2499⟩,⟨256085,1,13887⟩]
def c43 : List Block := [⟨906,1,14607⟩,⟨256085,1,13887⟩]
def c44 : List Block := [⟨5122,1,3843⟩,⟨90453,1,184575⟩]
def c45 : List Block := [⟨5122,1,3843⟩,⟨123221,1,164095⟩]
def c46 : List Block := [⟨5122,1,3843⟩,⟨221525,1,20735⟩]
def c47 : List Block := [⟨5122,1,3843⟩,⟨254293,1,255⟩]
def c48 : List Block := [⟨7178,1,2319⟩,⟨90453,1,184575⟩]
def c49 : List Block := [⟨7178,1,2319⟩,⟨123221,1,164095⟩]
def c50 : List Block := [⟨7178,1,2319⟩,⟨221525,1,20735⟩]
def c51 : List Block := [⟨7178,1,2319⟩,⟨254293,1,255⟩]
def c57 : List Block := [⟨18773,1,210687⟩,⟨98304,2,118784⟩]
def c62 : List Block := [⟨32768,2,20480⟩,⟨92503,1,186108⟩]
def c63 : List Block := [⟨32768,2,20480⟩,⟨207189,1,218879⟩]
def c65 : List Block := [⟨37890,1,24323⟩,⟨90453,1,184575⟩]
def c66 : List Block := [⟨37890,1,24323⟩,⟨221525,1,20735⟩]
def c67 : List Block := [⟨39946,1,22799⟩,⟨90453,1,184575⟩]
def c68 : List Block := [⟨39946,1,22799⟩,⟨221525,1,20735⟩]
def c70 : List Block := [⟨65536,2,98304⟩,⟨158039,1,120572⟩]
def c71 : List Block := [⟨65536,2,98304⟩,⟨182613,1,124671⟩]
def c73 : List Block := [⟨66178,1,100803⟩,⟨190549,1,112191⟩]
def c74 : List Block := [⟨66442,1,112911⟩,⟨190549,1,112191⟩]
def c75 : List Block := [⟨70658,1,102147⟩,⟨155989,1,119039⟩]
def c76 : List Block := [⟨70658,1,102147⟩,⟨188757,1,98559⟩]
def c77 : List Block := [⟨72714,1,100623⟩,⟨155989,1,119039⟩]
def c78 : List Block := [⟨72714,1,100623⟩,⟨188757,1,98559⟩]
def c80 : List Block := [⟨90453,1,184575⟩,⟨168962,1,188163⟩]
def c81 : List Block := [⟨90453,1,184575⟩,⟨171018,1,186639⟩]
def covers := [c40,c41,c43,c44,c45,c46,c47,c48,c49,c50,c51,c57,c62,c63,c65,c66,c67,c68,c70,c71,c73,c74,c75,c76,c77,c78,c80,c81]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,1),(⟨5,9,false⟩,1)],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[14,3,14,3,14,17,6,17,14,17,12,12,12,14,14,17,14,17],.palette #[14,3,14,3,14,17,6,17,14,17,12,12,12,14,14,14,14,17],.palette #[14,3,14,3,14,15,6,15,14,15,12,12,12,14,14,15,14,14],.palette #[14,3,14,3,14,9,6,9,14,9,12,12,12,14,14,14,14,14],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],65536⟩,.palette #[14,15,14,17,14,17,6,17,14,17,12,17,12,14,14,15,14,17],.palette #[14,15,14,11,14,11,6,11,14,11,12,11,12,14,14,15,14,14],.palette #[14,15,14,15,14,17,6,17,14,17,12,12,12,14,14,15,14,17],.palette #[14,15,14,15,14,9,6,9,14,9,12,12,12,14,14,15,14,14],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.palette #[14,16,14,12,14,12,6,9,12,9,12,14,12,14,14,14,16,14],.palette #[14,16,14,15,14,15,6,15,14,15,12,15,12,14,14,15,16,14],.palette #[14,16,14,11,14,11,6,11,14,11,12,11,12,14,14,14,16,14],.palette #[14,16,14,16,14,15,6,15,14,15,12,12,12,14,14,15,16,14],.palette #[14,16,14,16,14,9,6,9,14,9,12,12,12,14,14,14,16,14],.palette #[14,17,14,11,14,11,6,11,14,11,12,11,12,14,14,17,14,17],.palette #[14,17,14,17,14,9,6,9,14,9,12,12,12,14,14,17,14,17]]
private def groups : List PartitionJobs := [(c40,[((.cut 0),0)]),(c41,[((.cut 0),0)]),(c43,[((.cut 0),2)]),(c44,[((.cut 0),3)]),(c45,[((.cut 0),3)]),(c46,[((.cut 0),3)]),(c47,[((.cut 0),3)]),(c48,[((.cut 0),4)]),(c49,[((.cut 0),5)]),(c50,[((.cut 0),6)]),(c51,[((.cut 0),7)]),(c57,[((.cut 0),8)]),(c62,[((.cut 0),9)]),(c63,[((.cut 0),10)]),(c65,[((.cut 0),11)]),(c66,[((.cut 0),12)]),(c67,[((.cut 0),13)]),(c68,[((.cut 0),14)]),(c70,[((.cut 0),15)]),(c71,[((.cut 0),8)]),(c73,[((.cut 0),16)]),(c74,[((.cut 0),2)]),(c75,[((.cut 0),17)]),(c76,[((.cut 0),18)]),(c77,[((.cut 0),19)]),(c78,[((.cut 0),20)]),(c80,[((.cut 0),21)]),(c81,[((.cut 0),22)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
def t74 : RejectedPartition record.model := ⟨c74,rejects _ (by decide +kernel)⟩
def t75 : RejectedPartition record.model := ⟨c75,rejects _ (by decide +kernel)⟩
def t76 : RejectedPartition record.model := ⟨c76,rejects _ (by decide +kernel)⟩
def t77 : RejectedPartition record.model := ⟨c77,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGT40To81
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.ZEGT40To81.rejects
