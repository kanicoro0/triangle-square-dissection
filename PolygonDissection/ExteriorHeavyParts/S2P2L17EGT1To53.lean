import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT1To53
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1 : List Block := [⟨264,2,204⟩,⟨8194,2,208899⟩,⟨18453,1,120383⟩,⟨33472,1,190912⟩]
def c4 : List Block := [⟨320,2,24768⟩,⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
def c7 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨4640,1,3504⟩,⟨8256,2,221184⟩]
def c8 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨4640,1,3504⟩,⟨49152,2,184320⟩]
def c20 : List Block := [⟨258,2,12483⟩,⟨2069,1,99903⟩,⟨9416,1,224076⟩]
def c21 : List Block := [⟨258,2,12483⟩,⟨2069,1,99903⟩,⟨33984,1,191296⟩]
def c22 : List Block := [⟨258,2,12483⟩,⟨2069,1,99903⟩,⟨57408,2,110592⟩]
def c23 : List Block := [⟨258,2,12483⟩,⟨2069,1,99903⟩,⟨58056,1,113100⟩]
def c24 : List Block := [⟨258,2,12483⟩,⟨2069,1,99903⟩,⟨62536,1,114444⟩]
def c25 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨2069,1,99903⟩]
def c26 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨18453,1,120383⟩]
def c27 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨5152,1,3888⟩]
def c28 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨17056,1,23024⟩]
def c29 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨21536,1,24368⟩]
def c30 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨58018,1,125427⟩]
def c31 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨58080,1,113136⟩]
def c33 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨62560,1,114480⟩]
def c34 : List Block := [⟨264,2,204⟩,⟨8866,1,211443⟩,⟨18453,1,120383⟩]
def c36 : List Block := [⟨264,2,204⟩,⟨18453,1,120383⟩,⟨33410,1,178627⟩]
def c38 : List Block := [⟨264,2,204⟩,⟨18453,1,120383⟩,⟨41666,1,121283⟩]
def c40 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨25768,1,220028⟩]
def c42 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨57994,1,125391⟩]
def c44 : List Block := [⟨642,1,14787⟩,⟨2069,1,99903⟩,⟨57672,2,110796⟩]
def c45 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
def c46 : List Block := [⟨642,1,14787⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
def c47 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨16384,2,20480⟩]
def c48 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨41282,2,118979⟩]
def c49 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
def c50 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨57666,2,98499⟩]
def c51 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨8256,2,221184⟩]
def c52 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨24608,2,217136⟩]
def c53 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨49152,2,184320⟩]
def covers := [c1,c4,c7,c8,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c33,c34,c36,c38,c40,c42,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53]
private def nodes : Array Node := #[.palette #[14,13,14,3,14,12,15,9,8,9,12,14,12,13,14,15],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1024⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1,-1],32816⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],32768⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.pivot 9 [(⟨4,9,true⟩,8),(⟨5,9,false⟩,8)],.pivot 10 [(⟨3,10,true⟩,1)],.pivot 10 [(⟨2,10,false⟩,1)],.pivot 9 [(⟨2,9,true⟩,10),(⟨3,9,false⟩,11)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,-1,0,0,1,0,0,0],0⟩,.dual ⟨#[-1,0,0,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨0,9,true⟩,15),(⟨1,9,false⟩,15)],.pivot 10 [(⟨5,10,true⟩,14)],.pivot 10 [(⟨4,10,false⟩,14)],.pivot 9 [(⟨4,9,true⟩,17),(⟨5,9,false⟩,18)],.dual ⟨#[-1,0,1,0,-1,-1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,3,3,4,5,4,3,0,3,3,0,1],.dual ⟨#[-1,0,1,0,-1,-1,1,-1,1],0⟩,.dual ⟨#[-1,0,1,0,1,-1,-1,-1,1],0⟩,.pivot 8 [(⟨8,11,true⟩,21),(⟨8,13,true⟩,22),(⟨8,17,false⟩,23)],.palette #[14,13,14,3,14,12,13,9,8,9,12,14,12,13,14,13],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.pivot 9 [(⟨2,9,true⟩,26),(⟨3,9,false⟩,26),(⟨4,9,true⟩,27),(⟨5,9,false⟩,27)],.dual ⟨#[1,1,-1,-1,1,-1,-1,-1,-1],0⟩,.dual ⟨#[1,-1,1,-1,1,-1,-1,-1,-1],0⟩,.pivot 9 [(⟨2,9,true⟩,29),(⟨3,9,false⟩,29),(⟨4,9,true⟩,30),(⟨5,9,false⟩,30)],.palette #[0,1,0,2,0,2,3,4,3,1,2,0,1,2,4,1],.pivot 8 [(⟨8,11,false⟩,28),(⟨8,12,false⟩,31),(⟨8,17,false⟩,32)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,7,true⟩,34)],.pivot 1 [(⟨1,6,false⟩,34)],.pivot 0 [(⟨0,6,true⟩,35),(⟨0,7,false⟩,36)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩]
private def rows : List (Job × Nat) := [((c1,(.cut 0)),0),((c4,(.cut 0)),1),((c7,(.cut 0)),2),((c8,(.cut 0)),2),((c20,(.cut 1)),3),((c20,(.cut 13)),3),((c20,(.cut 3)),1),((c20,.anchor),4),((c20,.half),5),((c21,(.cut 0)),6),((c22,(.cut 0)),7),((c23,(.cut 0)),9),((c24,(.cut 0)),12),((c25,(.cut 0)),8),((c26,(.cut 0)),8),((c27,(.cut 0)),8),((c28,(.cut 0)),13),((c29,(.cut 0)),14),((c30,(.cut 0)),3),((c31,(.cut 0)),16),((c33,(.cut 0)),19),((c34,(.cut 0)),20),((c36,(.cut 0)),24),((c38,(.cut 0)),25),((c40,(.cut 0)),33),((c42,(.cut 0)),9),((c44,(.cut 0)),5),((c45,(.cut 0)),37),((c46,(.cut 0)),37),((c47,(.cut 0)),38),((c48,(.cut 0)),1),((c49,(.cut 0)),38),((c50,(.cut 0)),1),((c51,(.cut 0)),39),((c52,(.cut 0)),39),((c53,(.cut 0)),39)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t1 : RejectedPartition record.model := ⟨c1,rejects _ (by decide +kernel)⟩
def t4 : RejectedPartition record.model := ⟨c4,rejects _ (by decide +kernel)⟩
def t7 : RejectedPartition record.model := ⟨c7,rejects _ (by decide +kernel)⟩
def t8 : RejectedPartition record.model := ⟨c8,rejects _ (by decide +kernel)⟩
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
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT1To53
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.EGT1To53.rejects
