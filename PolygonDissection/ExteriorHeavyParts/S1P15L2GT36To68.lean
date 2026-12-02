import PolygonDissection.ExteriorHeavyParts.S1P15L2Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GT36To68
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c36 : List Block := [⟨4381,1,3315⟩,⟨9794,1,47747⟩,⟨16384,2,40960⟩]
def c37 : List Block := [⟨4381,1,3315⟩,⟨11330,1,48387⟩,⟨16384,2,40960⟩]
def c38 : List Block := [⟨258,2,24771⟩,⟨4117,1,3135⟩]
def c39 : List Block := [⟨258,2,24771⟩,⟨5149,1,3891⟩]
def c40 : List Block := [⟨264,2,204⟩,⟨4117,1,3135⟩]
def c42 : List Block := [⟨264,2,204⟩,⟨5173,1,3855⟩]
def c45 : List Block := [⟨264,2,204⟩,⟨21557,1,44815⟩]
def c48 : List Block := [⟨1026,2,25347⟩,⟨4117,1,3135⟩]
def c49 : List Block := [⟨1026,2,25347⟩,⟨4381,1,3315⟩]
def c56 : List Block := [⟨1290,2,25551⟩,⟨4117,1,3135⟩]
def c57 : List Block := [⟨1320,2,1020⟩,⟨2178,1,30275⟩]
def c58 : List Block := [⟨1320,2,1020⟩,⟨8706,1,31107⟩]
def c59 : List Block := [⟨1352,2,50124⟩,⟨4117,1,3135⟩]
def c61 : List Block := [⟨4117,1,3135⟩,⟨16648,2,41164⟩]
def c62 : List Block := [⟨4117,1,3135⟩,⟨17416,2,41740⟩]
def c63 : List Block := [⟨4117,1,3135⟩,⟨17704,2,41980⟩]
def c65 : List Block := [⟨4381,1,3315⟩,⟨17440,2,41776⟩]
def c67 : List Block := [⟨5149,1,3891⟩,⟨16672,2,41200⟩]
def c68 : List Block := [⟨5437,1,4035⟩,⟨16384,2,40960⟩]
def covers := [c36,c37,c38,c39,c40,c42,c45,c48,c49,c56,c57,c58,c59,c61,c62,c63,c65,c67,c68]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,1,0,-1,-1],256⟩,.dual ⟨#[-1,0,0,0,0,1,0,0],0⟩,.palette #[4,1,4,5,4,5,6,6,1,6,6,6,12,6,6],.dual ⟨#[0,0,0,0,0,0,0,0],32771⟩,.dual ⟨#[0,0,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨4,10,true⟩,4),(⟨5,10,false⟩,4)],.palette #[2,1,2,6,12,6,6,6,1,6,6,6,12,6,6],.dual ⟨#[0,-1,0,0,0,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,6),(⟨2,11,false⟩,7)],.pivot 2 [(⟨2,5,true⟩,6),(⟨2,10,true⟩,7)],.pivot 3 [(⟨2,3,true⟩,5),(⟨3,10,false⟩,8),(⟨3,11,true⟩,9)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[4,1,4,4,4,5,6,6,1,6,12,6,12,6,6],.palette #[4,6,4,3,4,6,6,6,8,6,6,6,12,6,6],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.pivot 8 [(⟨8,9,false⟩,0),(⟨8,9,true⟩,0),(⟨8,12,false⟩,14),(⟨8,12,true⟩,14)],.pivot 10 [(⟨1,10,false⟩,15),(⟨5,10,false⟩,15)],.palette #[12,6,4,3,4,6,6,6,8,6,6,6,12,6,6],.pivot 1 [(⟨1,4,true⟩,17),(⟨1,5,false⟩,15),(⟨1,11,true⟩,1)],.pivot 1 [(⟨1,4,true⟩,17),(⟨1,5,false⟩,15),(⟨1,10,false⟩,1)],.pivot 0 [(⟨0,1,true⟩,5),(⟨0,4,false⟩,16),(⟨0,10,true⟩,18),(⟨0,11,false⟩,19)],.palette #[4,6,4,3,4,6,6,13,8,13,13,13,12,13,6],.pivot 1 [(⟨1,4,true⟩,17),(⟨1,11,true⟩,1)],.pivot 1 [(⟨1,4,true⟩,17),(⟨1,10,false⟩,1)],.pivot 0 [(⟨0,1,true⟩,5),(⟨0,10,true⟩,22),(⟨0,11,false⟩,23)],.palette #[5,6,5,3,5,5,6,6,8,6,12,6,12,6,6],.palette #[5,6,5,3,5,5,6,6,8,6,14,6,14,6,14],.dual ⟨#[0,0,0,0,0,0,0,0],4096⟩,.palette #[4,1,4,5,4,5,6,6,6,6,1,6,12,6,6],.palette #[2,1,2,6,12,6,6,6,6,6,1,6,12,6,6],.pivot 2 [(⟨2,5,true⟩,29),(⟨2,11,false⟩,7)],.pivot 2 [(⟨2,5,true⟩,29),(⟨2,10,true⟩,7)],.pivot 3 [(⟨2,3,true⟩,5),(⟨3,10,false⟩,30),(⟨3,11,true⟩,31)],.palette #[4,1,4,4,4,5,6,6,12,6,1,6,12,6,6],.pivot 1 [(⟨0,1,true⟩,5),(⟨1,3,false⟩,5)],.pivot 14 [(⟨8,14,false⟩,0),(⟨12,14,true⟩,0)],.pivot 1 [(⟨1,12,true⟩,35)],.pivot 1 [(⟨1,10,false⟩,35)],.pivot 0 [(⟨0,10,true⟩,36),(⟨0,12,false⟩,37)],.dual ⟨#[0,0,0,0,0,0,0,0],256⟩,.palette #[4,14,4,3,4,14,6,14,6,14,6,14,12,14,14],.palette #[12,14,4,3,4,14,6,14,6,14,6,14,12,14,14],.pivot 1 [(⟨1,4,true⟩,41),(⟨1,11,true⟩,1)],.pivot 1 [(⟨1,4,true⟩,41),(⟨1,10,false⟩,1)],.pivot 0 [(⟨0,1,true⟩,5),(⟨0,10,true⟩,42),(⟨0,11,false⟩,43)],.pivot 12 [(⟨12,13,false⟩,44),(⟨12,13,true⟩,44)],.palette #[4,6,4,3,4,6,6,6,14,6,6,6,12,6,14],.palette #[12,6,12,3,12,6,6,6,8,6,6,6,12,6,14],.palette #[4,6,4,3,4,6,6,13,8,13,13,13,12,13,14],.palette #[12,6,4,3,4,6,6,6,14,6,6,6,12,6,14],.pivot 1 [(⟨1,4,true⟩,49),(⟨1,11,true⟩,1)],.pivot 1 [(⟨1,4,true⟩,49),(⟨1,10,false⟩,1)],.pivot 0 [(⟨0,1,true⟩,5),(⟨0,10,true⟩,50),(⟨0,11,false⟩,51)],.palette #[4,6,4,3,4,6,6,6,6,6,14,6,12,6,14],.palette #[12,6,12,3,12,6,6,6,6,6,10,6,12,6,14],.palette #[4,6,4,3,4,6,6,13,13,13,10,13,12,13,14],.palette #[12,6,4,3,4,6,6,6,6,6,14,6,12,6,14],.pivot 1 [(⟨1,4,true⟩,56),(⟨1,11,true⟩,1)],.pivot 1 [(⟨1,4,true⟩,56),(⟨1,10,false⟩,1)],.pivot 0 [(⟨0,1,true⟩,5),(⟨0,10,true⟩,57),(⟨0,11,false⟩,58)],.palette #[12,6,12,3,12,5,6,6,14,6,14,6,12,6,14],.dual ⟨#[-1,1,-1,0,0,1,0,0],0⟩,.pivot 10 [(⟨0,10,true⟩,61),(⟨1,10,false⟩,61)],.pivot 3 [(⟨2,3,true⟩,60),(⟨3,5,false⟩,62)],.palette #[4,6,4,4,4,5,6,6,12,6,14,6,12,6,14],.palette #[4,6,4,4,4,5,6,6,14,6,12,6,12,6,14]]
private def rows : List (Job × Nat) := [((c36,(.cut 0)),0),((c37,(.cut 0)),1),((c38,(.cut 1)),2),((c38,(.cut 3)),3),((c38,(.cut 5)),3),((c38,.anchor),10),((c38,.half),11),((c39,(.cut 1)),12),((c39,(.cut 3)),0),((c39,(.cut 5)),0),((c39,.anchor),7),((c39,.half),11),((c40,(.cut 1)),13),((c40,(.cut 3)),20),((c40,(.cut 5)),21),((c40,.anchor),24),((c40,.half),7),((c42,(.cut 1)),25),((c42,(.cut 3)),0),((c42,(.cut 5)),0),((c42,.anchor),4),((c42,.half),7),((c45,(.cut 1)),26),((c45,(.cut 3)),0),((c45,(.cut 5)),27),((c45,.anchor),4),((c45,.half),7),((c48,(.cut 1)),28),((c48,(.cut 3)),3),((c48,(.cut 5)),3),((c48,.anchor),32),((c48,.half),11),((c49,(.cut 1)),33),((c49,(.cut 3)),0),((c49,(.cut 5)),0),((c49,.anchor),7),((c49,.half),11),((c56,(.cut 0)),34),((c57,(.cut 0)),38),((c58,(.cut 0)),39),((c59,(.cut 1)),40),((c59,(.cut 3)),0),((c59,(.cut 5)),0),((c59,.anchor),45),((c59,.half),7),((c61,(.cut 1)),46),((c61,(.cut 3)),47),((c61,(.cut 5)),48),((c61,.anchor),52),((c61,.half),7),((c62,(.cut 1)),53),((c62,(.cut 3)),54),((c62,(.cut 5)),55),((c62,.anchor),59),((c62,.half),7),((c63,(.cut 0)),63),((c65,(.cut 1)),64),((c65,(.cut 3)),0),((c65,(.cut 5)),0),((c65,.anchor),7),((c65,.half),4),((c67,(.cut 1)),65),((c67,(.cut 3)),0),((c67,(.cut 5)),0),((c67,.anchor),7),((c67,.half),4),((c68,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t36 : RejectedPartition record.model := ⟨c36,rejects _ (by decide +kernel)⟩
def t37 : RejectedPartition record.model := ⟨c37,rejects _ (by decide +kernel)⟩
def t38 : RejectedPartition record.model := ⟨c38,rejects _ (by decide +kernel)⟩
def t39 : RejectedPartition record.model := ⟨c39,rejects _ (by decide +kernel)⟩
def t40 : RejectedPartition record.model := ⟨c40,rejects _ (by decide +kernel)⟩
def t42 : RejectedPartition record.model := ⟨c42,rejects _ (by decide +kernel)⟩
def t45 : RejectedPartition record.model := ⟨c45,rejects _ (by decide +kernel)⟩
def t48 : RejectedPartition record.model := ⟨c48,rejects _ (by decide +kernel)⟩
def t49 : RejectedPartition record.model := ⟨c49,rejects _ (by decide +kernel)⟩
def t56 : RejectedPartition record.model := ⟨c56,rejects _ (by decide +kernel)⟩
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t62 : RejectedPartition record.model := ⟨c62,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t65 : RejectedPartition record.model := ⟨c65,rejects _ (by decide +kernel)⟩
def t67 : RejectedPartition record.model := ⟨c67,rejects _ (by decide +kernel)⟩
def t68 : RejectedPartition record.model := ⟨c68,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GT36To68
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.GT36To68.rejects
