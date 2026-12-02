import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT57To97
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c57 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨26647,1,210492⟩]
def c58 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨26709,1,222783⟩]
def c59 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨57365,1,217151⟩]
def c60 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨83989,1,99903⟩]
def c61 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨116757,1,120383⟩]
def c62 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨18453,1,1599⟩]
def c65 : List Block := [⟨264,2,204⟩,⟨2722,1,16371⟩,⟨24597,1,196671⟩]
def c66 : List Block := [⟨264,2,204⟩,⟨2784,1,28656⟩,⟨24597,1,196671⟩]
def c67 : List Block := [⟨264,2,204⟩,⟨5152,1,3888⟩,⟨26647,1,210492⟩]
def c68 : List Block := [⟨264,2,204⟩,⟨8866,1,211443⟩,⟨116757,1,120383⟩]
def c70 : List Block := [⟨264,2,204⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
def c71 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨33440,1,23024⟩]
def c73 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨230018,1,223683⟩]
def c74 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨230080,1,211392⟩]
def c75 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨232098,1,225267⟩]
def c76 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨232130,1,200643⟩]
def c78 : List Block := [⟨264,2,204⟩,⟨26647,1,210492⟩,⟨98976,1,121328⟩]
def c79 : List Block := [⟨264,2,204⟩,⟨26647,1,210492⟩,⟨103456,1,122672⟩]
def c80 : List Block := [⟨264,2,204⟩,⟨26709,1,222783⟩,⟨66178,1,113091⟩]
def c82 : List Block := [⟨264,2,204⟩,⟨26709,1,222783⟩,⟨230018,1,223683⟩]
def c83 : List Block := [⟨264,2,204⟩,⟨33440,1,23024⟩,⟨83989,1,99903⟩]
def c84 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨74434,1,186819⟩]
def c85 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨78914,1,188163⟩]
def c86 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨205506,1,22979⟩]
def c87 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨209986,1,24323⟩]
def c88 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨66178,1,113091⟩]
def c90 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨68258,1,114675⟩]
def c92 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨199362,1,221123⟩]
def c93 : List Block := [⟨264,2,204⟩,⟨66178,1,113091⟩,⟨182293,1,185919⟩]
def c95 : List Block := [⟨264,2,204⟩,⟨74434,1,186819⟩,⟨149525,1,165439⟩]
def c96 : List Block := [⟨264,2,204⟩,⟨74434,1,186819⟩,⟨182293,1,185919⟩]
def c97 : List Block := [⟨264,2,204⟩,⟨83989,1,99903⟩,⟨172706,1,125427⟩]
def covers := [c57,c58,c59,c60,c61,c62,c65,c66,c67,c68,c70,c71,c73,c74,c75,c76,c78,c79,c80,c82,c83,c84,c85,c86,c87,c88,c90,c92,c93,c95,c96,c97]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],8192⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,3),(⟨5,9,false⟩,3)],.palette #[11,13,4,3,4,13,6,6,8,6,13,11,13,13,14,13,13,13],.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 1 [(⟨1,4,true⟩,5),(⟨1,10,true⟩,6)],.pivot 1 [(⟨1,4,true⟩,5),(⟨1,9,false⟩,6)],.pivot 0 [(⟨0,1,true⟩,4),(⟨0,9,true⟩,7),(⟨0,10,false⟩,8)],.pivot 13 [(⟨8,13,false⟩,9),(⟨11,13,true⟩,9)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],131264⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.palette #[4,13,4,3,4,13,17,13,8,13,17,16,17,13,14,16,16,17],.palette #[16,13,16,3,16,13,17,9,8,9,17,16,17,13,14,16,16,17],.dual ⟨#[-1,0,1,1,-1,1,-1,-1,-1],128⟩,.pivot 8 [(⟨8,11,true⟩,16),(⟨8,13,true⟩,17),(⟨8,17,true⟩,17)],.pivot 1 [(⟨1,5,false⟩,15),(⟨1,16,false⟩,18)],.palette #[16,13,4,3,4,13,17,13,8,13,17,16,17,13,14,16,16,17],.pivot 1 [(⟨1,4,true⟩,20),(⟨1,5,false⟩,18)],.pivot 0 [(⟨0,4,false⟩,19),(⟨0,16,true⟩,21)],.dual ⟨#[0,0,0,0,-1,-1,1,-1,-1],0⟩,.palette #[11,13,11,3,11,13,17,9,8,9,13,11,13,13,14,17,17,17],.palette #[11,13,4,3,4,13,17,17,8,17,13,11,13,13,14,17,17,17],.pivot 1 [(⟨1,4,true⟩,25),(⟨1,10,true⟩,6)],.pivot 1 [(⟨1,4,true⟩,25),(⟨1,9,false⟩,6)],.pivot 0 [(⟨0,1,true⟩,4),(⟨0,9,true⟩,26),(⟨0,10,false⟩,27)],.palette #[11,13,4,3,4,13,16,16,8,16,13,11,13,13,14,16,16,16],.pivot 1 [(⟨1,4,true⟩,29),(⟨1,10,true⟩,6)],.pivot 1 [(⟨1,4,true⟩,29),(⟨1,9,false⟩,6)],.pivot 0 [(⟨0,1,true⟩,4),(⟨0,9,true⟩,30),(⟨0,10,false⟩,31)],.pivot 14 [(⟨14,15,false⟩,28),(⟨14,15,true⟩,32)],.palette #[13,17,13,3,13,5,6,9,8,9,12,12,12,13,14,17,17,17],.dual ⟨#[1,0,0,0,-1,0,-1,-1,1],0⟩,.pivot 8 [(⟨8,11,true⟩,34),(⟨8,13,true⟩,35),(⟨8,14,false⟩,35)],.palette #[13,17,13,3,13,5,6,9,8,9,12,11,12,13,14,17,17,17],.pivot 8 [(⟨8,11,true⟩,37),(⟨8,13,true⟩,35),(⟨8,14,false⟩,35)],.pivot 9 [(⟨9,10,false⟩,36),(⟨9,10,true⟩,38)],.pivot 0 [(⟨0,16,false⟩,39),(⟨0,17,true⟩,39)],.dual ⟨#[0,0,0,0,0,0,0,0,0],132608⟩,.palette #[13,17,13,3,13,17,6,11,8,11,12,11,12,13,14,17,17,17],.palette #[13,17,4,3,4,17,6,17,8,17,6,17,6,13,14,17,17,17],.pivot 5 [(⟨5,17,false⟩,43)],.pivot 5 [(⟨5,16,true⟩,43)],.pivot 0 [(⟨0,16,false⟩,44),(⟨0,17,true⟩,45)],.palette #[13,17,13,3,13,5,17,11,8,11,12,11,12,13,14,17,17,17],.dual ⟨#[-1,0,0,1,0,0,0,0,0],0⟩,.palette #[0,1,2,1,0,3,4,1,5,1,4,1,4,2,6,2,1,4],.dual ⟨#[0,0,0,0,0,0,0,0,0],2⟩,.pivot 0 [(⟨0,3,true⟩,49),(⟨0,16,false⟩,50)],.palette #[13,17,13,3,13,12,13,9,8,9,12,13,12,13,14,17,17,17],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.dual ⟨#[-1,0,0,0,0,1,0,-1,0],0⟩,.palette #[4,16,4,3,4,16,17,16,8,16,17,16,17,13,14,13,16,17],.palette #[13,16,13,3,13,16,17,11,8,11,12,11,12,13,14,13,16,17],.palette #[4,16,4,3,4,16,17,11,8,11,12,11,12,13,14,13,16,17],.palette #[0,1,2,3,2,1,4,1,5,1,4,1,4,0,6,0,1,4],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.pivot 1 [(⟨1,4,true⟩,58),(⟨1,16,true⟩,59)],.palette #[13,17,13,3,13,5,17,11,8,11,12,11,12,13,14,13,17,17],.dual ⟨#[0,0,0,1,-1,0,0,-1,0],32771⟩,.pivot 12 [(⟨6,12,false⟩,62),(⟨7,12,true⟩,62),(⟨12,15,false⟩,48)],.palette #[17,13,17,3,17,12,13,9,8,9,12,17,12,13,14,17,13,17]]
private def groups : List PartitionJobs := [(c57,[((.cut 0),0)]),(c58,[((.cut 0),0)]),(c59,[((.cut 0),0)]),(c60,[((.cut 0),0)]),(c61,[((.cut 0),0)]),(c62,[((.cut 1),1),((.cut 13),2),((.cut 3),2),(.anchor,10),(.half,11)]),(c65,[((.cut 0),12)]),(c66,[((.cut 0),13)]),(c67,[((.cut 0),14)]),(c68,[((.cut 0),22)]),(c70,[((.cut 1),1),((.cut 13),23),((.cut 3),24),(.anchor,33),(.half,11)]),(c71,[((.cut 0),13)]),(c73,[((.cut 0),40)]),(c74,[((.cut 0),41)]),(c75,[((.cut 1),12),((.cut 13),42),((.cut 3),12),(.anchor,46),(.half,11)]),(c76,[((.cut 0),47)]),(c78,[((.cut 1),13),((.cut 13),1),((.cut 3),0),(.anchor,48),(.half,11)]),(c79,[((.cut 1),13),((.cut 13),1),((.cut 3),14),(.anchor,48),(.half,11)]),(c80,[((.cut 0),51)]),(c82,[((.cut 0),52)]),(c83,[((.cut 0),13)]),(c84,[((.cut 0),53)]),(c85,[((.cut 0),54)]),(c86,[((.cut 0),53)]),(c87,[((.cut 0),54)]),(c88,[((.cut 0),51)]),(c90,[((.cut 1),55),((.cut 13),56),((.cut 3),57),(.anchor,60),(.half,11)]),(c92,[((.cut 0),61)]),(c93,[((.cut 0),63)]),(c95,[((.cut 0),4)]),(c96,[((.cut 0),64)]),(c97,[((.cut 0),1)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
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
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t79 : RejectedPartition record.model := ⟨c79,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
def t95 : RejectedPartition record.model := ⟨c95,rejects _ (by decide +kernel)⟩
def t96 : RejectedPartition record.model := ⟨c96,rejects _ (by decide +kernel)⟩
def t97 : RejectedPartition record.model := ⟨c97,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT57To97
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.ZEGT57To97.rejects
