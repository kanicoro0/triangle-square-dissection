import PolygonDissection.ExteriorHeavyParts.S2P2L1Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGT38To88
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c38 : List Block := [⟨672,1,2544⟩,⟨2327,1,112380⟩,⟨8200,2,217100⟩]
def c40 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨16384,2,163840⟩]
def c41 : List Block := [⟨930,1,112947⟩,⟨2069,1,1599⟩,⟨8200,2,217100⟩]
def c42 : List Block := [⟨930,1,112947⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
def c43 : List Block := [⟨992,1,125232⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
def c44 : List Block := [⟨1154,1,15171⟩,⟨10589,1,177907⟩,⟨16384,2,163840⟩]
def c46 : List Block := [⟨2069,1,1599⟩,⟨5122,1,16131⟩,⟨24904,2,12492⟩]
def c47 : List Block := [⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8514,2,184515⟩]
def c48 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17032,1,186828⟩]
def c50 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17352,1,211212⟩]
def c51 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨17290,1,223503⟩]
def c52 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨17346,1,219395⟩]
def c53 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17026,1,178627⟩]
def c54 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17290,1,223503⟩]
def c55 : List Block := [⟨2069,1,1599⟩,⟨8514,2,184515⟩,⟨17056,1,166384⟩]
def c56 : List Block := [⟨2069,1,1599⟩,⟨8514,2,184515⟩,⟨21536,1,167728⟩]
def c57 : List Block := [⟨2069,1,1599⟩,⟨9130,1,190783⟩,⟨16384,2,163840⟩]
def c58 : List Block := [⟨2069,1,1599⟩,⟨9162,1,166159⟩,⟨16384,2,163840⟩]
def c59 : List Block := [⟨2069,1,1599⟩,⟨9186,1,186675⟩,⟨16384,2,163840⟩]
def c60 : List Block := [⟨2327,1,112380⟩,⟨5152,1,3888⟩,⟨8200,2,217100⟩]
def c61 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨17032,1,186828⟩]
def c63 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨21512,1,188172⟩]
def c64 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨17032,1,186828⟩]
def c65 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨17544,1,187212⟩]
def c66 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨21512,1,188172⟩]
def c67 : List Block := [⟨5122,1,16131⟩,⟨8520,2,176332⟩,⟨18453,1,165439⟩]
def c68 : List Block := [⟨5122,1,16131⟩,⟨10589,1,177907⟩,⟨16384,2,163840⟩]
def c78 : List Block := [⟨2069,1,1599⟩,⟨8458,2,188623⟩]
def c81 : List Block := [⟨2069,1,1599⟩,⟨24842,2,24783⟩]
def c86 : List Block := [⟨8458,2,188623⟩,⟨18453,1,165439⟩]
def c88 : List Block := [⟨10527,1,190192⟩,⟨16384,2,163840⟩]
def covers := [c38,c40,c41,c42,c43,c44,c46,c47,c48,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c63,c64,c65,c66,c67,c68,c78,c81,c86,c88]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,-1,-1],8192⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],524⟩,.dual ⟨#[-1,-1,1,0,0,1,0,0,0],0⟩,.pivot 9 [(⟨2,9,true⟩,3),(⟨3,9,false⟩,3)],.pivot 0 [(⟨0,4,false⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.pivot 1 [(⟨1,9,false⟩,7)],.pivot 1 [(⟨1,6,false⟩,7)],.pivot 0 [(⟨0,6,true⟩,8),(⟨0,9,true⟩,9)],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[4,14,4,14,4,5,6,14,14,14,6,11,6,13,14],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.pivot 9 [(⟨4,9,true⟩,11),(⟨5,9,false⟩,11)],.pivot 1 [(⟨1,3,false⟩,15)],.palette #[4,13,4,13,4,13,6,13,13,13,6,11,6,13,14],.pivot 6 [(⟨4,6,true⟩,0),(⟨5,6,false⟩,0)],.palette #[11,13,11,14,11,5,11,10,11,12,10,11,12,13,14],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨2,15,false⟩,21),(⟨3,15,true⟩,22),(⟨9,15,true⟩,23),(⟨14,15,true⟩,23)],.pivot 1 [(⟨1,10,true⟩,7)],.pivot 0 [(⟨0,9,true⟩,25),(⟨0,10,false⟩,8)],.pivot 1 [(⟨0,1,true⟩,15),(⟨1,3,false⟩,15)],.dual ⟨#[0,0,0,0,-1,0,1,0,-1],4111⟩]
private def rows : List (Job × Nat) := [((c38,(.cut 0)),0),((c40,(.cut 0)),1),((c41,(.cut 0)),2),((c42,(.cut 0)),5),((c43,(.cut 0)),6),((c44,(.cut 0)),10),((c46,(.cut 0)),7),((c47,(.cut 0)),11),((c48,(.cut 0)),12),((c50,(.cut 0)),12),((c51,(.cut 0)),13),((c52,(.cut 0)),14),((c53,(.cut 0)),14),((c54,(.cut 0)),16),((c55,(.cut 0)),11),((c56,(.cut 0)),11),((c57,(.cut 0)),17),((c58,(.cut 0)),16),((c59,(.cut 0)),5),((c60,(.cut 0)),11),((c61,(.cut 0)),15),((c63,(.cut 0)),18),((c64,(.cut 0)),15),((c65,(.cut 1)),12),((c65,(.cut 13)),19),((c65,(.cut 3)),1),((c65,.anchor),20),((c65,.half),24),((c66,(.cut 0)),18),((c67,(.cut 0)),7),((c68,(.cut 0)),26),((c78,(.cut 0)),27),((c81,(.cut 0)),27),((c86,(.cut 0)),15),((c88,(.cut 0)),28)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t50 : RejectedPartition record.model := ⟨c50,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t64 : RejectedPartition record.model := ⟨c64,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t66 : RejectedPartition record.model := ⟨c66,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
def t86 : RejectedPartition record.model := ⟨c86,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGT38To88
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGT38To88.rejects
