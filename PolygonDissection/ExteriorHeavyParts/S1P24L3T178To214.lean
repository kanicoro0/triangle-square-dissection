import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorPartitionRows
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T178To214
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c178 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨21508,1,48646⟩]
def c179 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17026,1,45955⟩]
def c180 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17538,1,46723⟩]
def c181 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨21506,1,48643⟩]
def c188 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
def c189 : List Block := [⟨5136,1,7704⟩,⟨10283,1,44158⟩,⟨16644,2,41350⟩]
def c190 : List Block := [⟨5136,1,7704⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
def c213 : List Block := [⟨10555,1,44518⟩,⟨16384,2,40960⟩]
def c214 : List Block := [⟨10557,1,44515⟩,⟨16384,2,40960⟩]
def covers := [c178,c179,c180,c181,c188,c189,c190,c213,c214]
private def nodes : Array Node := #[.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 11 [(⟨3,11,false⟩,0),(⟨4,11,true⟩,0),(⟨5,11,false⟩,1),(⟨6,11,true⟩,1)],.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,1,0,1,1,2],.pivot 1 [(⟨1,9,true⟩,3),(⟨1,12,false⟩,3),(⟨1,15,true⟩,4)],.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,1,2],.pivot 10 [(⟨2,10,false⟩,6),(⟨7,10,false⟩,7)],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.palette #[0,1,2,0,0,0,3,4,0,3,4,0,3,2,1],.pivot 10 [(⟨0,10,true⟩,6),(⟨7,10,false⟩,11)],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1],25⟩,.dual ⟨#[0,0,0,0,-1,0,1,-1],28⟩]
private def rows : List (Job × Nat) := [((c178,(.cut 1)),2),((c178,(.cut 3)),5),((c178,(.cut 5)),2),((c178,.anchor),1),((c178,.half),8),((c179,(.cut 1)),2),((c179,(.cut 3)),5),((c179,(.cut 5)),2),((c179,.anchor),9),((c179,.half),10),((c180,(.cut 1)),5),((c180,(.cut 3)),5),((c180,(.cut 5)),12),((c180,.anchor),13),((c180,.half),12),((c181,(.cut 1)),2),((c181,(.cut 3)),5),((c181,(.cut 5)),2),((c181,.anchor),1),((c181,.half),14),((c188,(.cut 0)),9),((c189,(.cut 0)),9),((c190,(.cut 0)),9),((c213,(.cut 0)),15),((c214,(.cut 0)),16)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
def t178 : RejectedPartition record.model := ⟨c178,rejects _ (by decide +kernel)⟩
def t179 : RejectedPartition record.model := ⟨c179,rejects _ (by decide +kernel)⟩
def t180 : RejectedPartition record.model := ⟨c180,rejects _ (by decide +kernel)⟩
def t181 : RejectedPartition record.model := ⟨c181,rejects _ (by decide +kernel)⟩
def t188 : RejectedPartition record.model := ⟨c188,rejects _ (by decide +kernel)⟩
def t189 : RejectedPartition record.model := ⟨c189,rejects _ (by decide +kernel)⟩
def t190 : RejectedPartition record.model := ⟨c190,rejects _ (by decide +kernel)⟩
def t213 : RejectedPartition record.model := ⟨c213,rejects _ (by decide +kernel)⟩
def t214 : RejectedPartition record.model := ⟨c214,rejects _ (by decide +kernel)⟩
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T178To214
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.T178To214.rejects
