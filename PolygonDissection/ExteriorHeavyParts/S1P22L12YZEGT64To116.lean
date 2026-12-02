import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT64To116
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨8850,1,54171⟩,⟨33028,2,24966⟩,⟨84009,1,44157⟩]
def c65 : List Block := [⟨8852,1,54174⟩,⟨33026,2,24963⟩,⟨84009,1,44157⟩]
def c66 : List Block := [⟨9364,1,54942⟩,⟨16681,1,509⟩,⟨34880,2,27744⟩]
def c67 : List Block := [⟨9424,1,55032⟩,⟨33026,2,24963⟩,⟨84009,1,44157⟩]
def c68 : List Block := [⟨16681,1,509⟩,⟨33922,1,30339⟩,⟨67600,2,44056⟩]
def c69 : List Block := [⟨16681,1,509⟩,⟨34832,2,27672⟩,⟨74374,1,29573⟩]
def c70 : List Block := [⟨16681,1,509⟩,⟨34832,2,27672⟩,⟨78854,1,32261⟩]
def c71 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩,⟨66180,1,45958⟩]
def c72 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩,⟨68244,1,49054⟩]
def c73 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩,⟨68292,1,49126⟩]
def c74 : List Block := [⟨24889,1,49637⟩,⟨33984,1,30432⟩,⟨67586,2,44035⟩]
def c75 : List Block := [⟨24889,1,49637⟩,⟨33984,1,30432⟩,⟨67588,2,44038⟩]
def c78 : List Block := [⟨272,2,408⟩,⟨26729,1,52253⟩]
def c80 : List Block := [⟨642,1,4995⟩,⟨59437,1,44155⟩]
def c81 : List Block := [⟨642,1,4995⟩,⟨124973,1,3195⟩]
def c82 : List Block := [⟨656,1,5016⟩,⟨59435,1,44158⟩]
def c83 : List Block := [⟨656,1,5016⟩,⟨59437,1,44155⟩]
def c84 : List Block := [⟨656,1,5016⟩,⟨124971,1,3198⟩]
def c85 : List Block := [⟨656,1,5016⟩,⟨124973,1,3195⟩]
def c86 : List Block := [⟨914,1,4635⟩,⟨59437,1,44155⟩]
def c87 : List Block := [⟨914,1,4635⟩,⟨124973,1,3195⟩]
def c88 : List Block := [⟨916,1,4638⟩,⟨59435,1,44158⟩]
def c89 : List Block := [⟨916,1,4638⟩,⟨124971,1,3198⟩]
def c90 : List Block := [⟨976,1,4728⟩,⟨59435,1,44158⟩]
def c91 : List Block := [⟨976,1,4728⟩,⟨124971,1,3198⟩]
def c98 : List Block := [⟨8208,2,49176⟩,⟨18793,1,3485⟩]
def c104 : List Block := [⟨16681,1,509⟩,⟨32768,2,24576⟩]
def c106 : List Block := [⟨16681,1,509⟩,⟨43014,2,44037⟩]
def c107 : List Block := [⟨16681,1,509⟩,⟨108550,2,3077⟩]
def c108 : List Block := [⟨18745,1,3557⟩,⟨32768,2,24576⟩]
def c115 : List Block := [⟨32768,2,24576⟩,⟨92463,1,28152⟩]
def c116 : List Block := [⟨32768,2,24576⟩,⟨92475,1,28134⟩]
def covers := [c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c78,c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,c90,c91,c98,c104,c106,c107,c108,c115,c116]
private def nodes : Array Node := #[.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],2048⟩,.dual ⟨#[0,-1,0,1,0,0,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.palette #[0,1,2,3,4,0,4,4,1,2,4,3,2,4,5,1,0],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.palette #[0,1,2,0,3,0,3,4,1,2,4,0,2,4,5,1,0],.pivot 10 [(⟨3,10,true⟩,4),(⟨4,10,false⟩,5),(⟨5,10,true⟩,6),(⟨6,10,false⟩,6),(⟨10,15,true⟩,7)],.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.dual ⟨#[1,0,0,-1,-1,1,-1,-1],0⟩,.pivot 2 [(⟨2,5,true⟩,9),(⟨2,8,true⟩,10)],.dual ⟨#[0,0,0,0,0,0,0,-1],2⟩,.dual ⟨#[0,0,-1,1,0,0,0,0],0⟩,.pivot 7 [(⟨5,7,true⟩,13),(⟨6,7,false⟩,13)],.dual ⟨#[-1,0,0,1,0,0,0,-1],0⟩,.palette #[13,15,16,13,4,13,6,9,8,9,12,12,12,13,14,15,16],.pivot 1 [(⟨1,7,true⟩,15),(⟨1,8,false⟩,15),(⟨1,13,false⟩,16)],.palette #[13,15,16,13,4,13,6,9,8,9,12,11,12,13,14,15,16],.pivot 1 [(⟨1,7,true⟩,15),(⟨1,8,false⟩,15),(⟨1,13,false⟩,18)],.pivot 10 [(⟨10,11,false⟩,17),(⟨10,11,true⟩,19)],.palette #[13,15,16,13,6,13,6,9,8,9,12,12,12,13,14,15,16],.pivot 1 [(⟨1,7,true⟩,15),(⟨1,8,false⟩,15),(⟨1,13,false⟩,21)],.palette #[13,15,16,13,6,13,6,9,8,9,12,11,12,13,14,15,16],.pivot 1 [(⟨1,7,true⟩,15),(⟨1,8,false⟩,15),(⟨1,13,false⟩,23)],.pivot 10 [(⟨10,11,false⟩,22),(⟨10,11,true⟩,24)],.pivot 4 [(⟨3,4,true⟩,20),(⟨4,6,false⟩,25)],.dual ⟨#[0,0,0,0,-1,1,-1,0],0⟩,.pivot 10 [(⟨9,10,true⟩,27),(⟨10,12,false⟩,27)],.pivot 3 [(⟨3,15,true⟩,28)],.palette #[13,15,16,5,4,5,16,16,15,16,12,16,12,13,14,15,16],.pivot 10 [(⟨9,10,true⟩,9),(⟨10,12,false⟩,9)],.pivot 5 [(⟨2,5,true⟩,30),(⟨5,15,true⟩,31)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,-1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[1,-1,0,0,0,0,0,0],4⟩,.dual ⟨#[1,-1,0,0,0,0,0,0],1⟩,.palette #[13,13,16,13,6,13,6,9,9,9,16,13,16,13,14,13,16],.palette #[13,13,12,13,6,13,6,9,9,9,12,13,12,13,14,13,13],.palette #[6,16,16,6,4,6,6,12,11,12,12,11,12,13,14,16,16],.dual ⟨#[0,0,0,0,0,0,0,-1],7682⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],256⟩,.palette #[3,15,15,3,9,8,9,9,8,9,16,15,16,15,14,15,16],.pivot 3 [(⟨3,6,true⟩,43),(⟨3,8,false⟩,2)],.pivot 3 [(⟨3,6,true⟩,43),(⟨3,7,true⟩,2)],.pivot 4 [(⟨3,4,true⟩,14),(⟨4,7,false⟩,44),(⟨4,8,true⟩,45)],.palette #[3,13,13,3,9,8,9,9,8,9,16,13,16,13,14,13,16],.pivot 3 [(⟨3,6,true⟩,47),(⟨3,8,false⟩,2)],.pivot 3 [(⟨3,6,true⟩,47),(⟨3,7,true⟩,2)],.pivot 4 [(⟨3,4,true⟩,14),(⟨4,7,false⟩,48),(⟨4,8,true⟩,49)],.pivot 1 [(⟨1,14,false⟩,46),(⟨1,14,true⟩,50)],.dual ⟨#[-1,0,0,0,0,1,0,-1],0⟩,.dual ⟨#[0,0,0,-1,0,0,0,0],0⟩,.palette #[3,13,13,3,9,8,9,9,8,9,12,11,12,13,14,13,13],.pivot 3 [(⟨3,6,true⟩,54),(⟨3,8,false⟩,2)],.pivot 3 [(⟨3,6,true⟩,54),(⟨3,7,true⟩,2)],.pivot 4 [(⟨3,4,true⟩,14),(⟨4,7,false⟩,55),(⟨4,8,true⟩,56)],.dual ⟨#[0,0,0,0,0,0,0,-1],4610⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],7⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1],25⟩]
private def groups : List PartitionJobs := [(c64,[((.cut 0),0)]),(c65,[((.cut 0),0)]),(c66,[((.cut 5),1),(.anchor,2),(.half,3)]),(c67,[((.cut 0),8)]),(c68,[((.cut 5),1),(.anchor,11),(.half,2)]),(c69,[((.cut 0),12)]),(c70,[((.cut 0),14)]),(c71,[((.cut 0),26)]),(c72,[((.cut 0),29)]),(c73,[((.cut 0),32)]),(c74,[((.cut 0),33)]),(c75,[((.cut 0),33)]),(c78,[((.cut 5),34),(.anchor,3),(.half,2)]),(c80,[((.cut 0),35)]),(c81,[((.cut 0),35)]),(c82,[((.cut 0),2)]),(c83,[((.cut 0),2)]),(c84,[((.cut 0),2)]),(c85,[((.cut 0),2)]),(c86,[((.cut 0),36)]),(c87,[((.cut 0),36)]),(c88,[((.cut 0),37)]),(c89,[((.cut 0),37)]),(c90,[((.cut 0),38)]),(c91,[((.cut 0),39)]),(c98,[((.cut 5),40),(.anchor,3),(.half,2)]),(c104,[((.cut 0),41)]),(c106,[((.cut 5),42),(.anchor,51),(.half,52)]),(c107,[((.cut 5),53),(.anchor,57),(.half,35)]),(c108,[((.cut 0),58)]),(c115,[((.cut 0),59)]),(c116,[((.cut 0),60)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t72 : RejectedPartition record.model := ⟨c72,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
def t74 : RejectedPartition record.model := ⟨c74,rejects _ (by decide +kernel)⟩
def t75 : RejectedPartition record.model := ⟨c75,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t89 : RejectedPartition record.model := ⟨c89,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t91 : RejectedPartition record.model := ⟨c91,rejects _ (by decide +kernel)⟩
def t98 : RejectedPartition record.model := ⟨c98,rejects _ (by decide +kernel)⟩
def t104 : RejectedPartition record.model := ⟨c104,rejects _ (by decide +kernel)⟩
def t106 : RejectedPartition record.model := ⟨c106,rejects _ (by decide +kernel)⟩
def t107 : RejectedPartition record.model := ⟨c107,rejects _ (by decide +kernel)⟩
def t108 : RejectedPartition record.model := ⟨c108,rejects _ (by decide +kernel)⟩
def t115 : RejectedPartition record.model := ⟨c115,rejects _ (by decide +kernel)⟩
def t116 : RejectedPartition record.model := ⟨c116,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT64To116
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.YZEGT64To116.rejects
