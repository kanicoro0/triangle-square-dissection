import PolygonDissection.ExteriorHeavyParts.S1P24L6Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT45To84
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c45 : List Block := [⟨656,1,5016⟩,⟨16642,2,24963⟩,⟨34857,1,44157⟩]
def c46 : List Block := [⟨656,1,5016⟩,⟨16642,2,24963⟩,⟨43053,1,27771⟩]
def c47 : List Block := [⟨656,1,5016⟩,⟨16644,2,24966⟩,⟨34857,1,44157⟩]
def c48 : List Block := [⟨656,1,5016⟩,⟨16704,2,25056⟩,⟨43051,1,27774⟩]
def c49 : List Block := [⟨656,1,5016⟩,⟨16704,2,25056⟩,⟨43053,1,27771⟩]
def c50 : List Block := [⟨914,1,4635⟩,⟨16384,2,24576⟩,⟨43053,1,27771⟩]
def c51 : List Block := [⟨916,1,4638⟩,⟨16384,2,24576⟩,⟨43051,1,27774⟩]
def c52 : List Block := [⟨976,1,4728⟩,⟨2089,1,3197⟩,⟨16384,2,24576⟩]
def c53 : List Block := [⟨976,1,4728⟩,⟨8194,2,49155⟩,⟨18473,1,27773⟩]
def c54 : List Block := [⟨976,1,4728⟩,⟨16384,2,24576⟩,⟨43051,1,27774⟩]
def c55 : List Block := [⟨1154,1,5763⟩,⟨2089,1,3197⟩,⟨16384,2,24576⟩]
def c56 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
def c57 : List Block := [⟨1154,1,5763⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
def c58 : List Block := [⟨1154,1,5763⟩,⟨16644,2,24966⟩,⟨34857,1,44157⟩]
def c59 : List Block := [⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
def c60 : List Block := [⟨1168,1,5784⟩,⟨16384,2,24576⟩,⟨43311,1,28152⟩]
def c61 : List Block := [⟨1810,1,1179⟩,⟨2089,1,3197⟩,⟨8256,2,49248⟩]
def c62 : List Block := [⟨1810,1,1179⟩,⟨2089,1,3197⟩,⟨16384,2,24576⟩]
def c63 : List Block := [⟨1812,1,1182⟩,⟨2089,1,3197⟩,⟨8256,2,49248⟩]
def c64 : List Block := [⟨1812,1,1182⟩,⟨2089,1,3197⟩,⟨16384,2,24576⟩]
def c65 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨8256,2,49248⟩]
def c66 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨16704,2,25056⟩]
def c67 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨24838,2,41349⟩]
def c68 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩,⟨50626,1,55139⟩]
def c69 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩,⟨50628,1,55142⟩]
def c70 : List Block := [⟨2089,1,3197⟩,⟨8528,2,49656⟩,⟨17538,1,30339⟩]
def c71 : List Block := [⟨2089,1,3197⟩,⟨9362,1,54939⟩,⟨16704,2,25056⟩]
def c72 : List Block := [⟨2089,1,3197⟩,⟨9364,1,54942⟩,⟨16704,2,25056⟩]
def c73 : List Block := [⟨2089,1,3197⟩,⟨16384,2,24576⟩,⟨41606,1,29573⟩]
def c74 : List Block := [⟨2089,1,3197⟩,⟨16384,2,24576⟩,⟨41878,1,29213⟩]
def c75 : List Block := [⟨2089,1,3197⟩,⟨16384,2,24576⟩,⟨42450,1,30587⟩]
def c76 : List Block := [⟨2089,1,3197⟩,⟨16384,2,24576⟩,⟨42514,1,25883⟩]
def c77 : List Block := [⟨2089,1,3197⟩,⟨16384,2,24576⟩,⟨42516,1,25886⟩]
def c78 : List Block := [⟨2361,1,3557⟩,⟨16384,2,24576⟩,⟨41606,1,29573⟩]
def c79 : List Block := [⟨2361,1,3557⟩,⟨16384,2,24576⟩,⟨42118,1,30341⟩]
def c80 : List Block := [⟨2361,1,3557⟩,⟨16384,2,24576⟩,⟨46086,1,32261⟩]
def c81 : List Block := [⟨5122,1,7683⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
def c82 : List Block := [⟨5122,1,7683⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
def c83 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
def c84 : List Block := [⟨5136,1,7704⟩,⟨8514,2,49635⟩,⟨18473,1,27773⟩]
def covers := [c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,c80,c81,c82,c83,c84]
private def nodes : Array Node := #[.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.palette #[13,4,13,13,4,13,12,9,9,9,12,13,12,13,14,13],.dual ⟨#[1,-1,0,0,-1,0,1,-1],1⟩,.palette #[11,13,13,11,6,11,6,9,9,9,13,11,13,13,14,13],.palette #[14,13,15,14,6,14,6,9,9,9,15,14,15,13,14,15],.palette #[13,13,12,13,6,13,6,9,9,9,12,13,12,13,14,13],.dual ⟨#[0,0,0,0,0,0,0,-1],256⟩,.palette #[15,1,15,15,13,15,6,10,11,12,10,11,12,13,15,15],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.palette #[15,1,15,15,4,15,13,10,11,12,10,11,12,13,15,15],.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.palette #[15,1,14,15,13,15,13,7,8,12,7,11,12,13,14,15],.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.pivot 3 [(⟨3,5,false⟩,13),(⟨3,11,false⟩,14),(⟨3,15,false⟩,13)],.palette #[0,1,2,3,4,3,4,1,2,4,1,0,4,4,2,3],.palette #[0,1,2,0,3,0,3,1,2,4,1,0,4,4,2,0],.pivot 11 [(⟨3,11,false⟩,14),(⟨4,11,true⟩,14),(⟨5,11,false⟩,13),(⟨6,11,true⟩,16),(⟨11,15,false⟩,17)],.pivot 4 [(⟨4,6,false⟩,15),(⟨4,11,true⟩,14),(⟨4,15,true⟩,18)],.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,0,0,0,0,0,-1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[1,-1,0,0,-1,1,0,0],4⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[0,0,0,0,0,0,0,0],8⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],128⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.palette #[11,14,15,11,4,11,6,14,13,15,14,11,15,13,14,15],.dual ⟨#[1,0,0,1,-1,-1,-1,1],0⟩,.pivot 1 [(⟨1,9,true⟩,13),(⟨1,12,true⟩,30),(⟨1,13,false⟩,13)],.pivot 4 [(⟨3,4,true⟩,29),(⟨4,6,false⟩,31)],.dual ⟨#[1,-1,0,1,-1,1,-1,-1],4⟩,.palette #[11,13,13,11,12,11,12,9,12,9,12,11,12,13,14,13],.dual ⟨#[0,0,0,0,-1,0,0,-1],0⟩,.pivot 10 [(⟨5,10,true⟩,27),(⟨6,10,false⟩,27)],.pivot 7 [(⟨0,7,true⟩,36),(⟨2,7,false⟩,36)],.palette #[5,13,13,5,5,5,6,10,11,12,10,11,12,13,14,13],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 7 [(⟨5,7,true⟩,40),(⟨6,7,false⟩,40)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.pivot 7 [(⟨3,7,true⟩,42),(⟨4,7,false⟩,42)]]
private def rows : List (Job × Nat) := [((c45,(.cut 0)),0),((c46,(.cut 0)),0),((c47,(.cut 0)),0),((c48,(.cut 0)),0),((c49,(.cut 0)),0),((c50,(.cut 0)),1),((c51,(.cut 0)),2),((c52,(.cut 0)),3),((c53,(.cut 0)),4),((c54,(.cut 0)),5),((c55,(.cut 0)),6),((c56,(.cut 5)),7),((c56,.anchor),8),((c56,.half),9),((c57,(.cut 5)),10),((c57,.anchor),8),((c57,.half),11),((c58,(.cut 5)),12),((c58,.anchor),8),((c58,.half),19),((c59,(.cut 5)),0),((c59,.anchor),8),((c59,.half),20),((c60,(.cut 5)),0),((c60,.anchor),21),((c60,.half),22),((c61,(.cut 5)),21),((c61,.anchor),23),((c61,.half),24),((c62,(.cut 0)),21),((c63,(.cut 5)),25),((c63,.anchor),0),((c63,.half),24),((c64,(.cut 0)),21),((c65,(.cut 0)),0),((c66,(.cut 0)),0),((c67,(.cut 0)),0),((c68,(.cut 5)),26),((c68,.anchor),27),((c68,.half),0),((c69,(.cut 5)),26),((c69,.anchor),28),((c69,.half),0),((c70,(.cut 0)),32),((c71,(.cut 5)),6),((c71,.anchor),33),((c71,.half),24),((c72,(.cut 5)),6),((c72,.anchor),0),((c72,.half),24),((c73,(.cut 0)),34),((c74,(.cut 0)),9),((c75,(.cut 0)),26),((c76,(.cut 0)),35),((c77,(.cut 0)),35),((c78,(.cut 0)),37),((c79,(.cut 5)),38),((c79,.anchor),0),((c79,.half),39),((c80,(.cut 0)),41),((c81,(.cut 0)),41),((c82,(.cut 0)),43),((c83,(.cut 0)),0),((c84,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t46 : RejectedPartition record.model := ⟨c46,rejects _ (by decide +kernel)⟩
def t47 : RejectedPartition record.model := ⟨c47,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT45To84
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.EGT45To84.rejects
