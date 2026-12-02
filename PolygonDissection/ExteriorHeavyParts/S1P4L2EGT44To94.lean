import PolygonDissection.ExteriorHeavyParts.S1P4L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGT44To94
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c44 : List Block := [⟨4098,2,27651⟩,⟨16661,1,255⟩,⟨35496,1,47100⟩]
def c45 : List Block := [⟨4104,2,3084⟩,⟨10242,1,32259⟩,⟨16661,1,255⟩]
def c46 : List Block := [⟨4104,2,3084⟩,⟨10272,1,7728⟩,⟨16661,1,255⟩]
def c47 : List Block := [⟨4104,2,3084⟩,⟨10272,1,7728⟩,⟨49429,1,41215⟩]
def c49 : List Block := [⟨4104,2,3084⟩,⟨10530,1,32499⟩,⟨49685,1,41407⟩]
def c51 : List Block := [⟨4104,2,3084⟩,⟨16661,1,255⟩,⟨43040,1,48688⟩]
def c52 : List Block := [⟨4160,2,52224⟩,⟨10248,1,7692⟩,⟨16661,1,255⟩]
def c53 : List Block := [⟨4160,2,52224⟩,⟨16661,1,255⟩,⟨41992,1,47884⟩]
def c54 : List Block := [⟨4362,2,27855⟩,⟨10272,1,7728⟩,⟨49685,1,41407⟩]
def c55 : List Block := [⟨6338,1,47683⟩,⟨16917,1,447⟩,⟨32768,2,40960⟩]
def c56 : List Block := [⟨10248,1,7692⟩,⟨16661,1,255⟩,⟨32768,2,40960⟩]
def c57 : List Block := [⟨10248,1,7692⟩,⟨20759,1,27900⟩,⟨33312,2,41392⟩]
def c58 : List Block := [⟨14376,1,4668⟩,⟨16661,1,255⟩,⟨32768,2,40960⟩]
def c67 : List Block := [⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c68 : List Block := [⟨1160,1,4940⟩,⟨20501,1,3135⟩]
def c70 : List Block := [⟨1474,1,45955⟩,⟨20501,1,3135⟩]
def c78 : List Block := [⟨10242,1,32259⟩,⟨50005,1,24959⟩]
def c79 : List Block := [⟨10248,1,7692⟩,⟨49943,1,49532⟩]
def c80 : List Block := [⟨10248,1,7692⟩,⟨50005,1,24959⟩]
def c81 : List Block := [⟨10304,1,56832⟩,⟨49943,1,49532⟩]
def c82 : List Block := [⟨14346,1,29199⟩,⟨50005,1,24959⟩]
def c83 : List Block := [⟨14376,1,4668⟩,⟨49943,1,49532⟩]
def c84 : List Block := [⟨14376,1,4668⟩,⟨50005,1,24959⟩]
def c85 : List Block := [⟨14408,1,53772⟩,⟨49943,1,49532⟩]
def c88 : List Block := [⟨20501,1,3135⟩,⟨33928,1,45900⟩]
def c90 : List Block := [⟨20501,1,3135⟩,⟨34242,1,4995⟩]
def c91 : List Block := [⟨20501,1,3135⟩,⟨34248,1,29580⟩]
def c92 : List Block := [⟨20501,1,3135⟩,⟨34730,1,53823⟩]
def c93 : List Block := [⟨20501,1,3135⟩,⟨34762,1,4623⟩]
def c94 : List Block := [⟨20501,1,3135⟩,⟨34792,1,29244⟩]
def covers := [c44,c45,c46,c47,c49,c51,c52,c53,c54,c55,c56,c57,c58,c67,c68,c70,c78,c79,c80,c81,c82,c83,c84,c85,c88,c90,c91,c92,c93,c94]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,0],64⟩,.dual ⟨#[0,-1,1,1,-1,1,-1,-1],236⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.palette #[4,5,4,3,4,5,6,6,5,15,6,5,12,5,14,15],.dual ⟨#[-1,0,1,1,-1,0,-1,-1],0⟩,.palette #[15,8,15,3,15,8,6,6,8,15,6,13,12,13,14,15],.pivot 6 [(⟨6,9,false⟩,5),(⟨6,12,true⟩,5),(⟨6,14,false⟩,6)],.pivot 1 [(⟨1,5,false⟩,4),(⟨1,7,false⟩,7)],.palette #[15,13,4,3,4,13,6,6,13,15,6,13,12,13,14,15],.pivot 1 [(⟨1,4,true⟩,9),(⟨1,5,false⟩,7)],.pivot 0 [(⟨0,4,false⟩,8),(⟨0,7,true⟩,10)],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[8,6,8,5,8,5,6,6,8,6,6,13,13,13,14,15],.palette #[15,15,15,12,15,12,6,12,15,15,12,13,12,13,14,15],.palette #[6,3,6,3,6,10,6,10,6,6,10,13,13,13,14,6],.palette #[15,15,15,5,15,5,6,6,15,15,6,13,13,13,14,15],.palette #[6,10,6,5,6,5,6,10,6,6,10,13,13,13,14,6],.palette #[15,15,15,6,15,10,6,10,15,15,10,13,13,13,14,15],.palette #[4,15,4,15,4,15,6,15,15,15,15,6,12,6,14,15],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.pivot 10 [(⟨4,10,true⟩,21),(⟨5,10,false⟩,21)],.pivot 1 [(⟨1,3,false⟩,22)],.palette #[12,13,12,5,12,5,6,6,6,6,6,13,12,13,14,6]]
private def rows : List (Job × Nat) := [((c44,(.cut 1)),0),((c44,.anchor),1),((c44,.half),2),((c45,(.cut 0)),2),((c46,(.cut 0)),3),((c47,(.cut 0)),3),((c49,(.cut 0)),11),((c51,(.cut 0)),3),((c52,(.cut 0)),12),((c53,(.cut 0)),12),((c54,(.cut 0)),3),((c55,(.cut 0)),2),((c56,(.cut 0)),12),((c57,(.cut 0)),13),((c58,(.cut 0)),14),((c67,(.cut 0)),2),((c68,(.cut 0)),12),((c70,(.cut 0)),2),((c78,(.cut 0)),2),((c79,(.cut 0)),12),((c80,(.cut 0)),12),((c81,(.cut 0)),15),((c82,(.cut 0)),16),((c83,(.cut 0)),17),((c84,(.cut 0)),18),((c85,(.cut 0)),19),((c88,(.cut 0)),12),((c90,(.cut 0)),2),((c91,(.cut 0)),12),((c92,(.cut 0)),20),((c93,(.cut 0)),23),((c94,(.cut 0)),24)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t44 : RejectedPartition record.model := ⟨c44,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t51 : RejectedPartition record.model := ⟨c51,rejects _ (by decide +kernel)⟩
def t52 : RejectedPartition record.model := ⟨c52,rejects _ (by decide +kernel)⟩
def t53 : RejectedPartition record.model := ⟨c53,rejects _ (by decide +kernel)⟩
def t54 : RejectedPartition record.model := ⟨c54,rejects _ (by decide +kernel)⟩
def t55 : RejectedPartition record.model := ⟨c55,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t78 : RejectedPartition record.model := ⟨c78,rejects _ (by decide +kernel)⟩
def t79 : RejectedPartition record.model := ⟨c79,rejects _ (by decide +kernel)⟩
def t80 : RejectedPartition record.model := ⟨c80,rejects _ (by decide +kernel)⟩
def t81 : RejectedPartition record.model := ⟨c81,rejects _ (by decide +kernel)⟩
def t82 : RejectedPartition record.model := ⟨c82,rejects _ (by decide +kernel)⟩
def t83 : RejectedPartition record.model := ⟨c83,rejects _ (by decide +kernel)⟩
def t84 : RejectedPartition record.model := ⟨c84,rejects _ (by decide +kernel)⟩
def t85 : RejectedPartition record.model := ⟨c85,rejects _ (by decide +kernel)⟩
def t88 : RejectedPartition record.model := ⟨c88,rejects _ (by decide +kernel)⟩
def t90 : RejectedPartition record.model := ⟨c90,rejects _ (by decide +kernel)⟩
def t91 : RejectedPartition record.model := ⟨c91,rejects _ (by decide +kernel)⟩
def t92 : RejectedPartition record.model := ⟨c92,rejects _ (by decide +kernel)⟩
def t93 : RejectedPartition record.model := ⟨c93,rejects _ (by decide +kernel)⟩
def t94 : RejectedPartition record.model := ⟨c94,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGT44To94
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.EGT44To94.rejects
