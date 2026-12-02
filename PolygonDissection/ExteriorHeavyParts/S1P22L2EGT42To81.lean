import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT42To81
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c42 : List Block := [⟨916,1,29214⟩,⟨24617,1,49277⟩,⟨34818,2,44035⟩]
def c43 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
def c44 : List Block := [⟨1154,1,5763⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
def c45 : List Block := [⟨1154,1,5763⟩,⟨10260,2,52254⟩,⟨16681,1,25085⟩]
def c46 : List Block := [⟨1154,1,5763⟩,⟨10308,2,52326⟩,⟨16681,1,25085⟩]
def c47 : List Block := [⟨1154,1,5763⟩,⟨16681,1,25085⟩,⟨34820,2,44038⟩]
def c48 : List Block := [⟨1154,1,5763⟩,⟨18473,1,3197⟩,⟨32768,2,40960⟩]
def c49 : List Block := [⟨1168,1,5784⟩,⟨2370,2,28131⟩,⟨24617,1,49277⟩]
def c50 : List Block := [⟨1168,1,5784⟩,⟨2372,2,28134⟩,⟨24617,1,49277⟩]
def c51 : List Block := [⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
def c52 : List Block := [⟨1168,1,5784⟩,⟨24617,1,49277⟩,⟨35078,2,52613⟩]
def c53 : List Block := [⟨1168,1,5784⟩,⟨26927,1,44536⟩,⟨32768,2,40960⟩]
def c54 : List Block := [⟨2064,2,3096⟩,⟨5184,1,7776⟩,⟨16681,1,25085⟩]
def c55 : List Block := [⟨2064,2,3096⟩,⟨5184,1,7776⟩,⟨24617,1,49277⟩]
def c56 : List Block := [⟨2064,2,3096⟩,⟨5442,1,32739⟩,⟨24617,1,49277⟩]
def c57 : List Block := [⟨2064,2,3096⟩,⟨5444,1,32742⟩,⟨24617,1,49277⟩]
def c58 : List Block := [⟨2064,2,3096⟩,⟨13378,1,56931⟩,⟨16681,1,25085⟩]
def c59 : List Block := [⟨2064,2,3096⟩,⟨13380,1,56934⟩,⟨16681,1,25085⟩]
def c60 : List Block := [⟨2064,2,3096⟩,⟨16681,1,25085⟩,⟨37890,1,48643⟩]
def c61 : List Block := [⟨2064,2,3096⟩,⟨16681,1,25085⟩,⟨37892,1,48646⟩]
def c62 : List Block := [⟨2064,2,3096⟩,⟨16681,1,25085⟩,⟨46086,1,32261⟩]
def c63 : List Block := [⟨2322,2,28059⟩,⟨5184,1,7776⟩,⟨24617,1,49277⟩]
def c64 : List Block := [⟨2324,2,28062⟩,⟨5184,1,7776⟩,⟨24617,1,49277⟩]
def c65 : List Block := [⟨5122,1,7683⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
def c66 : List Block := [⟨5122,1,7683⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
def c67 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c68 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
def c69 : List Block := [⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨16681,1,25085⟩]
def c70 : List Block := [⟨5136,1,7704⟩,⟨8256,2,49248⟩,⟨18473,1,3197⟩]
def c71 : List Block := [⟨5136,1,7704⟩,⟨16681,1,25085⟩,⟨34818,2,44035⟩]
def c72 : List Block := [⟨5136,1,7704⟩,⟨16681,1,25085⟩,⟨34820,2,44038⟩]
def c73 : List Block := [⟨5136,1,7704⟩,⟨24617,1,49277⟩,⟨34818,2,44035⟩]
def c74 : List Block := [⟨5396,1,32670⟩,⟨24617,1,49277⟩,⟨34818,2,44035⟩]
def c75 : List Block := [⟨7248,1,4728⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c76 : List Block := [⟨8194,2,49155⟩,⟨16681,1,25085⟩,⟨37892,1,48646⟩]
def c77 : List Block := [⟨8194,2,49155⟩,⟨16681,1,25085⟩,⟨39956,1,45598⟩]
def c78 : List Block := [⟨8194,2,49155⟩,⟨16681,1,25085⟩,⟨40004,1,45670⟩]
def c79 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩,⟨33412,1,45958⟩]
def c80 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩,⟨33924,1,46726⟩]
def c81 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩,⟨37892,1,48646⟩]
def covers := [c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,c80,c81]
private def nodes : Array Node := #[.dual ⟨#[1,-1,0,0,-1,0,1,-1],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],97⟩,.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[0,0,0,0,0,0,0,0],25⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.pivot 8 [(⟨3,8,false⟩,8),(⟨4,8,true⟩,8),(⟨5,8,false⟩,7),(⟨6,8,true⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,-1],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],8⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],32⟩,.dual ⟨#[1,0,-1,1,-1,0,-1,-1],0⟩,.pivot 7 [(⟨7,9,false⟩,15),(⟨7,12,true⟩,15)],.pivot 6 [(⟨6,14,true⟩,16)],.palette #[0,1,2,3,1,0,4,2,1,2,1,5,1,3,6,2],.palette #[0,1,2,0,3,0,4,2,1,2,1,5,1,0,6,2],.pivot 0 [(⟨0,4,true⟩,18),(⟨0,14,false⟩,19)],.palette #[13,15,12,5,4,5,12,9,12,9,12,11,12,13,14,15],.pivot 5 [(⟨2,5,true⟩,21),(⟨5,14,false⟩,16)],.palette #[0,1,2,3,4,3,2,1,2,1,2,5,2,0,6,1],.palette #[0,1,2,0,3,0,4,1,2,1,2,5,2,0,6,1],.pivot 2 [(⟨2,5,true⟩,23),(⟨2,14,true⟩,24)],.dual ⟨#[1,0,-1,-1,-1,0,1,-1],0⟩,.palette #[0,1,2,0,3,0,2,2,0,2,4,5,4,2,6,1],.pivot 1 [(⟨1,9,true⟩,15),(⟨1,12,false⟩,15),(⟨1,15,false⟩,27)],.pivot 8 [(⟨5,8,false⟩,28),(⟨6,8,true⟩,28)],.pivot 7 [(⟨2,7,false⟩,29),(⟨5,7,true⟩,28),(⟨6,7,false⟩,28)],.palette #[0,1,2,0,3,0,1,1,0,1,4,5,4,1,6,2],.pivot 1 [(⟨1,9,false⟩,15),(⟨1,12,true⟩,15),(⟨1,15,true⟩,31)],.pivot 8 [(⟨5,8,false⟩,32),(⟨6,8,true⟩,32)],.pivot 7 [(⟨0,7,true⟩,33),(⟨5,7,true⟩,32),(⟨6,7,false⟩,32)],.palette #[8,13,13,8,4,8,9,9,8,9,12,11,12,13,14,13],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 7 [(⟨5,7,true⟩,36),(⟨6,7,false⟩,36)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.pivot 7 [(⟨3,7,true⟩,38),(⟨4,7,false⟩,38)],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.dual ⟨#[1,-1,0,1,-1,0,-1,-1],0⟩,.pivot 7 [(⟨7,9,false⟩,41),(⟨7,12,true⟩,41)],.pivot 3 [(⟨3,14,false⟩,42)],.pivot 2 [(⟨2,14,true⟩,11)],.palette #[8,13,15,8,6,8,6,15,8,15,12,12,12,13,14,15],.palette #[8,13,15,8,11,8,11,11,8,11,12,11,12,13,14,15],.palette #[8,13,15,8,15,8,9,9,8,9,12,12,12,13,14,15],.palette #[8,13,15,8,9,8,15,9,8,9,12,12,12,13,14,15],.pivot 7 [(⟨2,7,false⟩,10)],.palette #[11,13,15,11,11,11,6,10,11,12,10,11,12,13,14,15],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,1,5,2],.pivot 7 [(⟨2,7,false⟩,51),(⟨7,10,false⟩,52)]]
private def rows : List (Job × Nat) := [((c42,(.cut 0)),0),((c43,(.cut 5)),1),((c43,.anchor),2),((c43,.half),3),((c44,(.cut 5)),4),((c44,.anchor),2),((c44,.half),5),((c45,(.cut 5)),6),((c45,.anchor),2),((c45,.half),7),((c46,(.cut 5)),6),((c46,.anchor),2),((c46,.half),8),((c47,(.cut 5)),6),((c47,.anchor),2),((c47,.half),9),((c48,(.cut 0)),10),((c49,(.cut 0)),11),((c50,(.cut 0)),11),((c51,(.cut 5)),11),((c51,.anchor),2),((c51,.half),12),((c52,(.cut 0)),11),((c53,(.cut 5)),11),((c53,.anchor),2),((c53,.half),13),((c54,(.cut 0)),14),((c55,(.cut 0)),14),((c56,(.cut 5)),17),((c56,.anchor),20),((c56,.half),11),((c57,(.cut 5)),22),((c57,.anchor),25),((c57,.half),11),((c58,(.cut 0)),26),((c59,(.cut 0)),26),((c60,(.cut 0)),30),((c61,(.cut 0)),34),((c62,(.cut 0)),35),((c63,(.cut 0)),14),((c64,(.cut 0)),14),((c65,(.cut 0)),37),((c66,(.cut 0)),39),((c67,(.cut 0)),11),((c68,(.cut 0)),40),((c69,(.cut 0)),11),((c70,(.cut 0)),40),((c71,(.cut 0)),11),((c72,(.cut 0)),11),((c73,(.cut 0)),11),((c74,(.cut 5)),43),((c74,.anchor),44),((c74,.half),14),((c75,(.cut 0)),45),((c76,(.cut 0)),46),((c77,(.cut 0)),47),((c78,(.cut 0)),48),((c79,(.cut 0)),49),((c80,(.cut 5)),50),((c80,.anchor),2),((c80,.half),53),((c81,(.cut 0)),37)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t43 : RejectedPartition record.model := ⟨c43,rejects _ (by decide +kernel)⟩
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
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT42To81
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.EGT42To81.rejects
