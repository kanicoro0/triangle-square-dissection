import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.T57To73
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c57 : List Block := [⟨5122,1,3843⟩,⟨8200,2,24588⟩,⟨51541,1,26367⟩]
def c58 : List Block := [⟨5122,1,3843⟩,⟨16392,2,217100⟩,⟨43349,1,218879⟩]
def c59 : List Block := [⟨5122,1,3843⟩,⟨18773,1,190207⟩,⟨40968,2,188428⟩]
def c60 : List Block := [⟨5122,1,3843⟩,⟨26709,1,177727⟩,⟨33032,2,176332⟩]
def c61 : List Block := [⟨5122,1,3843⟩,⟨26973,1,165619⟩,⟨32768,2,163840⟩]
def c63 : List Block := [⟨8194,2,24579⟩,⟨18773,1,190207⟩,⟨33928,1,166732⟩]
def c73 : List Block := [⟨18773,1,190207⟩,⟨32768,2,163840⟩]
def covers := [c57,c58,c59,c60,c61,c63,c73]
private def nodes : Array Node := #[.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[14,13,14,15,14,5,6,10,14,12,10,14,12,13,14,15],.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],32⟩,.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],16⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨4,15,false⟩,4),(⟨5,15,true⟩,5),(⟨7,15,false⟩,6)],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],8⟩,.dual ⟨#[-1,1,0,0,-1,0,1,-1,-1],4⟩,.pivot 15 [(⟨2,15,false⟩,9),(⟨3,15,true⟩,10),(⟨6,15,true⟩,6)],.dual ⟨#[0,0,0,0,-1,0,1,-1,-1],8192⟩]
private def rows : List (Job × Nat) := [((c57,(.cut 0)),0),((c58,(.cut 0)),0),((c59,(.cut 0)),0),((c60,(.cut 0)),0),((c61,(.cut 0)),0),((c63,(.cut 1)),1),((c63,(.cut 11)),2),((c63,(.cut 13)),3),((c63,(.cut 3)),7),((c63,(.cut 5)),2),((c63,(.cut 7)),2),((c63,(.cut 9)),2),((c63,.anchor),8),((c63,.half),11),((c73,(.cut 0)),12)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t57 : RejectedPartition record.model := ⟨c57,rejects _ (by decide +kernel)⟩
def t58 : RejectedPartition record.model := ⟨c58,rejects _ (by decide +kernel)⟩
def t59 : RejectedPartition record.model := ⟨c59,rejects _ (by decide +kernel)⟩
def t60 : RejectedPartition record.model := ⟨c60,rejects _ (by decide +kernel)⟩
def t61 : RejectedPartition record.model := ⟨c61,rejects _ (by decide +kernel)⟩
def t63 : RejectedPartition record.model := ⟨c63,rejects _ (by decide +kernel)⟩
def t73 : RejectedPartition record.model := ⟨c73,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.T57To73
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.T57To73.rejects
