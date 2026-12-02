import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
import PolygonDissection.ExteriorGroupedJobs
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT56To87
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c56 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨16661,1,98559⟩]
def c57 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩]
def c58 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩]
def c59 : List Block := [⟨642,1,2499⟩,⟨2056,2,1548⟩,⟨253973,1,122943⟩]
def c60 : List Block := [⟨642,1,2499⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩]
def c61 : List Block := [⟨642,1,2499⟩,⟨2112,2,26112⟩,⟨253973,1,122943⟩]
def c62 : List Block := [⟨642,1,2499⟩,⟨2344,2,100092⟩,⟨253973,1,122943⟩]
def c63 : List Block := [⟨642,1,2499⟩,⟨2376,2,124620⟩,⟨57365,1,208959⟩]
def c64 : List Block := [⟨642,1,2499⟩,⟨2376,2,124620⟩,⟨253973,1,122943⟩]
def c65 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨248149,1,198399⟩]
def c66 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨51485,1,112371⟩]
def c67 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨182293,1,177727⟩]
def c68 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨248093,1,222963⟩]
def c69 : List Block := [⟨642,1,2499⟩,⟨16661,1,98559⟩,⟨174152,2,120332⟩]
def c70 : List Block := [⟨642,1,2499⟩,⟨16661,1,98559⟩,⟨239688,2,99852⟩]
def c71 : List Block := [⟨642,1,2499⟩,⟨18773,1,124671⟩,⟨237576,2,122892⟩]
def c72 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
def c73 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨166216,2,218828⟩]
def c74 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨231720,2,222972⟩]
def c75 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨231752,2,198348⟩]
def c76 : List Block := [⟨642,1,2499⟩,⟨26653,1,198195⟩,⟨32768,2,12288⟩]
def c77 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨33032,2,110796⟩]
def c78 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨163840,2,176128⟩]
def c79 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨229640,2,221388⟩]
def c80 : List Block := [⟨642,1,2499⟩,⟨32768,2,12288⟩,⟨149525,1,165439⟩]
def c81 : List Block := [⟨642,1,2499⟩,⟨33032,2,110796⟩,⟨92213,1,218639⟩]
def c82 : List Block := [⟨642,1,2499⟩,⟨33032,2,110796⟩,⟨215061,1,185919⟩]
def c83 : List Block := [⟨642,1,2499⟩,⟨35112,2,112380⟩,⟨90133,1,217151⟩]
def c84 : List Block := [⟨642,1,2499⟩,⟨40968,2,208908⟩,⟨215061,1,185919⟩]
def c85 : List Block := [⟨642,1,2499⟩,⟨40968,2,208908⟩,⟨215381,1,210687⟩]
def c86 : List Block := [⟨642,1,2499⟩,⟨41288,2,184524⟩,⟨83989,1,22079⟩]
def c87 : List Block := [⟨642,1,2499⟩,⟨41288,2,184524⟩,⟨149525,1,165439⟩]
def covers := [c56,c57,c58,c59,c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,c80,c81,c82,c83,c84,c85,c86,c87]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩]
private def groups : List PartitionJobs := [(c56,[((.cut 0),0)]),(c57,[((.cut 0),0)]),(c58,[((.cut 0),0)]),(c59,[((.cut 0),0)]),(c60,[((.cut 0),0)]),(c61,[((.cut 0),0)]),(c62,[((.cut 0),0)]),(c63,[((.cut 0),0)]),(c64,[((.cut 0),0)]),(c65,[((.cut 0),0)]),(c66,[((.cut 0),0)]),(c67,[((.cut 0),0)]),(c68,[((.cut 0),0)]),(c69,[((.cut 0),0)]),(c70,[((.cut 0),0)]),(c71,[((.cut 0),0)]),(c72,[((.cut 0),0)]),(c73,[((.cut 0),0)]),(c74,[((.cut 0),0)]),(c75,[((.cut 0),0)]),(c76,[((.cut 0),0)]),(c77,[((.cut 0),0)]),(c78,[((.cut 0),0)]),(c79,[((.cut 0),0)]),(c80,[((.cut 0),0)]),(c81,[((.cut 0),0)]),(c82,[((.cut 0),0)]),(c83,[((.cut 0),0)]),(c84,[((.cut 0),0)]),(c85,[((.cut 0),0)]),(c86,[((.cut 0),0)]),(c87,[((.cut 0),0)])]
private theorem checked : groups.all (partitionTest record.model nodes 4)=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_partitionTests checked
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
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
def t76 : RejectedPartition record.model := ⟨c76,rejects _ (by decide +kernel)⟩
def t77 : RejectedPartition record.model := ⟨c77,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t79 : RejectedPartition record.model := ⟨c79,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
def t87 : RejectedPartition record.model := ⟨c87,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT56To87
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.ZEGT56To87.rejects
