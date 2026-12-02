import PolygonDissection.ExteriorHeavyParts.S1P24L1Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.GT32To73
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨1154,1,5763⟩,⟨2089,1,3197⟩,⟨16384,2,40960⟩]
def c33 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
def c34 : List Block := [⟨1154,1,5763⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
def c35 : List Block := [⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c36 : List Block := [⟨1168,1,5784⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
def c37 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨8256,2,49248⟩]
def c38 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨8454,2,41349⟩]
def c39 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩,⟨17858,1,55139⟩]
def c40 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩,⟨17860,1,55142⟩]
def c41 : List Block := [⟨2089,1,3197⟩,⟨9110,1,45597⟩,⟨16384,2,40960⟩]
def c42 : List Block := [⟨2089,1,3197⟩,⟨9682,1,46971⟩,⟨16384,2,40960⟩]
def c43 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17028,1,45958⟩]
def c44 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17540,1,46726⟩]
def c45 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨21508,1,48646⟩]
def c46 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17026,1,45955⟩]
def c47 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17538,1,46723⟩]
def c48 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨21506,1,48643⟩]
def c49 : List Block := [⟨5122,1,7683⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
def c50 : List Block := [⟨5122,1,7683⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
def c51 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c52 : List Block := [⟨5136,1,7704⟩,⟨8454,2,41349⟩,⟨18473,1,44157⟩]
def c62 : List Block := [⟨2089,1,3197⟩,⟨24838,2,389⟩]
def c70 : List Block := [⟨8454,2,41349⟩,⟨21520,1,48664⟩]
def c72 : List Block := [⟨10555,1,44518⟩,⟨16384,2,40960⟩]
def c73 : List Block := [⟨10557,1,44515⟩,⟨16384,2,40960⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,c50,c51,c52,c62,c70,c72,c73]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1],256⟩,.dual ⟨#[0,0,0,0,0,0,0,0],7⟩,.dual ⟨#[0,0,0,0,0,0,0,0],28⟩,.dual ⟨#[0,0,0,0,0,0,0,0],97⟩,.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[1,-1,0,0,-1,0,1,-1],2⟩,.dual ⟨#[0,0,0,0,0,0,0,0],100⟩,.dual ⟨#[0,0,0,0,0,0,0,0],25⟩,.dual ⟨#[1,0,-1,0,-1,0,1,-1],2⟩,.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0],0⟩,.dual ⟨#[1,-1,0,1,-1,1,-1,-1],4⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0],37⟩,.dual ⟨#[0,0,0,0,0,0,0,-1],128⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.dual ⟨#[1,0,-1,1,-1,1,-1,-1],1⟩,.pivot 7 [(⟨2,7,false⟩,0)],.palette #[11,13,14,11,11,11,6,10,11,12,10,11,12,13,14],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,1,2],.pivot 7 [(⟨2,7,false⟩,19),(⟨7,10,false⟩,20)],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 7 [(⟨5,7,true⟩,22),(⟨6,7,false⟩,22)],.pivot 7 [(⟨0,7,true⟩,0)],.palette #[11,14,13,11,11,11,6,10,11,12,10,11,12,13,14],.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,2,1],.pivot 7 [(⟨0,7,true⟩,19),(⟨7,10,false⟩,26)],.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.pivot 7 [(⟨3,7,true⟩,28),(⟨4,7,false⟩,28)],.dual ⟨#[0,0,0,0,0,0,0,0],386⟩,.palette #[5,13,13,5,6,5,6,12,13,12,12,11,12,13,13],.pivot 10 [(⟨5,10,true⟩,15),(⟨6,10,false⟩,15)],.palette #[3,13,13,3,12,11,12,9,13,9,12,11,12,13,13],.pivot 3 [(⟨3,6,true⟩,33),(⟨3,11,false⟩,9)],.pivot 3 [(⟨3,6,true⟩,33),(⟨3,10,true⟩,9)],.pivot 4 [(⟨3,4,true⟩,32),(⟨4,10,false⟩,34),(⟨4,11,true⟩,35)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[11,13,13,11,12,11,11,11,13,11,12,11,12,13,14],.dual ⟨#[0,0,0,0,-1,0,1,-1],25⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1],28⟩]
private def rows : List (Job × Nat) := [((c32,(.cut 0)),0),((c33,(.cut 1)),1),((c33,(.cut 3)),2),((c33,(.cut 5)),3),((c33,.anchor),4),((c33,.half),5),((c34,(.cut 1)),1),((c34,(.cut 3)),6),((c34,(.cut 5)),7),((c34,.anchor),4),((c34,.half),8),((c35,(.cut 1)),9),((c35,(.cut 3)),1),((c35,(.cut 5)),9),((c35,.anchor),4),((c35,.half),10),((c36,(.cut 1)),9),((c36,(.cut 3)),1),((c36,(.cut 5)),9),((c36,.anchor),11),((c36,.half),12),((c37,(.cut 0)),9),((c38,(.cut 0)),9),((c39,(.cut 1)),13),((c39,(.cut 3)),14),((c39,(.cut 5)),14),((c39,.anchor),15),((c39,.half),9),((c40,(.cut 1)),7),((c40,(.cut 3)),14),((c40,(.cut 5)),14),((c40,.anchor),16),((c40,.half),9),((c41,(.cut 0)),5),((c42,(.cut 0)),14),((c43,(.cut 0)),17),((c44,(.cut 1)),1),((c44,(.cut 3)),7),((c44,(.cut 5)),18),((c44,.anchor),9),((c44,.half),21),((c45,(.cut 0)),23),((c46,(.cut 0)),24),((c47,(.cut 1)),1),((c47,(.cut 3)),2),((c47,(.cut 5)),25),((c47,.anchor),9),((c47,.half),27),((c48,(.cut 0)),23),((c49,(.cut 0)),23),((c50,(.cut 0)),29),((c51,(.cut 0)),9),((c52,(.cut 0)),9),((c62,(.cut 1)),30),((c62,(.cut 3)),30),((c62,(.cut 5)),31),((c62,.anchor),36),((c62,.half),37),((c70,(.cut 0)),38),((c72,(.cut 0)),39),((c73,(.cut 0)),40)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t32 : RejectedPartition record.model := ⟨c32,rejects _ (by decide +kernel)⟩
def t33 : RejectedPartition record.model := ⟨c33,rejects _ (by decide +kernel)⟩
def t34 : RejectedPartition record.model := ⟨c34,rejects _ (by decide +kernel)⟩
def t35 : RejectedPartition record.model := ⟨c35,rejects _ (by decide +kernel)⟩
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t41 : RejectedPartition record.model := ⟨c41,rejects _ (by decide +kernel)⟩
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
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t70 : RejectedPartition record.model := ⟨c70,rejects _ (by decide +kernel)⟩
def t72 : RejectedPartition record.model := ⟨c72,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.GT32To73
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.GT32To73.rejects
