import PolygonDissection.ExteriorHeavyParts.S2P1L26Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGT43To86
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c43 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c44 : List Block := [⟨1154,1,15171⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
def c45 : List Block := [⟨1160,1,2892⟩,⟨2370,2,218819⟩,⟨24597,1,196671⟩]
def c46 : List Block := [⟨1160,1,2892⟩,⟨2370,2,218819⟩,⟨57365,1,217151⟩]
def c50 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
def c51 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨35106,2,222963⟩]
def c52 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨35138,2,198339⟩]
def c54 : List Block := [⟨1832,1,98940⟩,⟨18453,1,165439⟩,⟨32768,2,20480⟩]
def c55 : List Block := [⟨2370,2,218819⟩,⟨24597,1,196671⟩,⟨33416,1,22988⟩]
def c56 : List Block := [⟨2370,2,218819⟩,⟨24597,1,196671⟩,⟨33928,1,23372⟩]
def c59 : List Block := [⟨8514,2,184515⟩,⟨18453,1,165439⟩,⟨33416,1,22988⟩]
def c60 : List Block := [⟨9162,1,186639⟩,⟨18453,1,165439⟩,⟨32768,2,20480⟩]
def c61 : List Block := [⟨9384,1,199548⟩,⟨16661,1,98559⟩,⟨32768,2,20480⟩]
def c67 : List Block := [⟨642,1,14787⟩,⟨59477,1,112191⟩]
def c68 : List Block := [⟨648,1,2508⟩,⟨59415,1,124476⟩]
def c69 : List Block := [⟨648,1,2508⟩,⟨59477,1,112191⟩]
def c70 : List Block := [⟨704,1,27072⟩,⟨59415,1,124476⟩]
def c71 : List Block := [⟨906,1,112911⟩,⟨59477,1,112191⟩]
def c74 : List Block := [⟨968,1,125196⟩,⟨59415,1,124476⟩]
def c86 : List Block := [⟨16661,1,98559⟩,⟨43018,2,124431⟩]
def covers := [c43,c44,c45,c46,c50,c51,c52,c54,c55,c56,c59,c60,c61,c67,c68,c69,c70,c71,c74,c86]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,9,false⟩,0)],.pivot 1 [(⟨1,6,false⟩,0)],.pivot 0 [(⟨0,6,true⟩,1),(⟨0,9,true⟩,2)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,-1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,-1,0,-1,1,1,-1,0],0⟩,.pivot 9 [(⟨4,9,true⟩,8),(⟨5,9,false⟩,8)],.dual ⟨#[0,0,0,0,0,0,0,-1,0],1024⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],16384⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,12),(⟨5,9,false⟩,12)],.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.pivot 6 [(⟨4,6,true⟩,14),(⟨5,6,false⟩,14)]]
private def rows : List (Job × Nat) := [((c43,(.cut 0)),3),((c44,(.cut 0)),4),((c45,(.cut 0)),5),((c46,(.cut 0)),5),((c50,(.cut 0)),6),((c51,(.cut 0)),5),((c52,(.cut 0)),5),((c54,(.cut 0)),7),((c55,(.cut 0)),6),((c56,(.cut 0)),5),((c59,(.cut 0)),6),((c60,(.cut 0)),9),((c61,(.cut 0)),10),((c67,(.cut 0)),4),((c68,(.cut 0)),5),((c69,(.cut 0)),5),((c70,(.cut 0)),11),((c71,(.cut 0)),13),((c74,(.cut 0)),13),((c86,(.cut 0)),15)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t69 : RejectedPartition record.model := ⟨c69,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t71 : RejectedPartition record.model := ⟨c71,rejects _ (by decide +kernel)⟩
def t74 : RejectedPartition record.model := ⟨c74,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGT43To86
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.EGT43To86.rejects
