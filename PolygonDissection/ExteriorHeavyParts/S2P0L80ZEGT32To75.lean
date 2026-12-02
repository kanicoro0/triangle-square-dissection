import PolygonDissection.ExteriorHeavyParts.S2P0L80Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.ZEGT32To75
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨906,1,2319⟩,⟨125013,1,165439⟩]
def c33 : List Block := [⟨906,1,2319⟩,⟨223317,1,22079⟩]
def c37 : List Block := [⟨10581,1,26367⟩,⟨114690,2,188419⟩]
def c42 : List Block := [⟨18773,1,210687⟩,⟨98304,2,118784⟩]
def c43 : List Block := [⟨18773,1,210687⟩,⟨237570,2,208899⟩]
def c44 : List Block := [⟨32768,2,20480⟩,⟨92503,1,186108⟩]
def c46 : List Block := [⟨33410,1,22979⟩,⟨92245,1,185919⟩]
def c47 : List Block := [⟨33410,1,22979⟩,⟨223317,1,22079⟩]
def c48 : List Block := [⟨33674,1,22799⟩,⟨92245,1,185919⟩]
def c49 : List Block := [⟨33674,1,22799⟩,⟨223317,1,22079⟩]
def c50 : List Block := [⟨65536,2,98304⟩,⟨158039,1,120572⟩]
def c51 : List Block := [⟨65536,2,98304⟩,⟨182613,1,124671⟩]
def c53 : List Block := [⟨66178,1,100803⟩,⟨157781,1,120383⟩]
def c54 : List Block := [⟨66178,1,100803⟩,⟨190549,1,99903⟩]
def c55 : List Block := [⟨66442,1,100623⟩,⟨157781,1,120383⟩]
def c56 : List Block := [⟨66442,1,100623⟩,⟨190549,1,99903⟩]
def c58 : List Block := [⟨76117,1,124671⟩,⟨163840,2,184320⟩]
def c60 : List Block := [⟨90453,1,184575⟩,⟨168962,1,188163⟩]
def c61 : List Block := [⟨90453,1,184575⟩,⟨171018,1,186639⟩]
def c75 : List Block := [⟨254293,1,255⟩]
def covers := [c32,c33,c37,c42,c43,c44,c46,c47,c48,c49,c50,c51,c53,c54,c55,c56,c58,c60,c61,c75]
private def nodes : Array Node := #[.palette #[16,3,16,3,16,17,6,9,9,9,17,16,17,16,16,16,16,17],.palette #[17,3,17,3,17,15,6,9,9,9,15,17,15,17,17,15,17,17],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 16 [],.pivot 13 [(⟨1,13,false⟩,4)],.pivot 13 [(⟨0,13,true⟩,4)],.pivot 12 [(⟨0,12,false⟩,5),(⟨1,12,true⟩,6)],.dual ⟨#[0,0,0,0,-1,0,1,-1,0],65539⟩,.palette #[16,15,16,17,16,17,6,9,17,9,17,16,17,16,16,15,16,17],.palette #[17,15,17,12,17,12,6,9,12,9,12,17,12,17,17,15,17,17],.palette #[16,15,16,15,16,17,6,9,9,9,17,16,17,16,16,15,16,17],.palette #[17,15,17,15,17,12,6,9,9,9,12,17,12,17,17,15,17,17],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],8195⟩,.palette #[17,16,17,15,17,15,6,9,15,9,15,17,15,17,17,15,16,17],.palette #[13,16,13,12,13,12,6,9,12,9,12,13,12,13,13,13,16,13],.palette #[17,16,17,16,17,15,6,9,9,9,15,17,15,17,17,15,16,17],.palette #[13,16,13,16,13,12,6,9,9,9,12,13,12,13,13,13,16,13],.palette #[16,17,16,11,16,11,6,11,16,11,12,11,12,16,16,17,16,17],.palette #[16,17,16,17,16,9,6,9,16,9,12,12,12,16,16,17,16,17],.palette #[8,12,8,12,8,12,6,12,8,12,12,12,12,17,17,17,17,17]]
private def groups : List PartitionJobs := [(c32,[((.cut 0),0)]),(c33,[((.cut 0),1)]),(c37,[((.cut 0),2)]),(c42,[((.cut 0),3)]),(c43,[((.cut 0),7)]),(c44,[((.cut 0),8)]),(c46,[((.cut 0),9)]),(c47,[((.cut 0),10)]),(c48,[((.cut 0),11)]),(c49,[((.cut 0),12)]),(c50,[((.cut 0),13)]),(c51,[((.cut 0),2)]),(c53,[((.cut 0),14)]),(c54,[((.cut 0),15)]),(c55,[((.cut 0),16)]),(c56,[((.cut 0),17)]),(c58,[((.cut 0),2)]),(c60,[((.cut 0),18)]),(c61,[((.cut 0),19)]),(c75,[((.cut 0),20)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t75 : RejectedPartition record.model := ⟨c75,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.ZEGT32To75
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.ZEGT32To75.rejects
