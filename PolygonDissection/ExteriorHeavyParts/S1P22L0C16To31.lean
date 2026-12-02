import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C16To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨5184,1,7776⟩,⟨2708,1,49054⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c17 : List Block := [⟨5136,1,7704⟩,⟨2756,1,49126⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c18 : List Block := [⟨704,1,5088⟩,⟨7188,1,45598⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c19 : List Block := [⟨656,1,5016⟩,⟨7236,1,45670⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c20 : List Block := [⟨5184,1,7776⟩,⟨2052,2,44038⟩,⟨8850,1,54171⟩,⟨16681,1,25085⟩]
def c21 : List Block := [⟨5136,1,7704⟩,⟨2052,2,44038⟩,⟨8898,1,54243⟩,⟨16681,1,25085⟩]
def c22 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨10246,2,27653⟩,⟨16681,1,25085⟩]
def c23 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨10246,2,27653⟩,⟨16681,1,25085⟩]
def c24 : List Block := [⟨704,1,5088⟩,⟨2052,2,44038⟩,⟨13330,1,56859⟩,⟨16681,1,25085⟩]
def c25 : List Block := [⟨656,1,5016⟩,⟨2052,2,44038⟩,⟨13378,1,56931⟩,⟨16681,1,25085⟩]
def c26 : List Block := [⟨12880,1,56184⟩,⟨1156,1,5766⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c27 : List Block := [⟨9424,1,55032⟩,⟨4612,1,6918⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c28 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c29 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c30 : List Block := [⟨5184,1,7776⟩,⟨8852,1,54174⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c31 : List Block := [⟨5136,1,7704⟩,⟨8900,1,54246⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[0,1,2,0,2,0,3,2,0,2,4,2,4,1,5],.palette #[0,1,2,0,3,0,2,2,0,2,4,2,4,1,5],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.palette #[0,1,2,0,1,0,3,1,0,1,4,2,4,1,5],.palette #[0,1,2,0,3,0,1,1,0,1,4,2,4,1,5],.palette #[0,1,1,0,2,0,3,2,0,2,4,1,4,1,5],.palette #[0,1,1,0,2,0,3,3,0,3,4,1,4,1,5],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 11 [(⟨3,11,false⟩,8),(⟨4,11,true⟩,8),(⟨5,11,false⟩,9),(⟨6,11,true⟩,9)],.pivot 10 [(⟨3,10,true⟩,8),(⟨4,10,false⟩,8),(⟨5,10,true⟩,9),(⟨6,10,false⟩,9)],.palette #[0,1,2,0,3,0,4,5,1,5,4,0,4,2,6],.palette #[0,1,2,0,3,0,4,5,1,5,3,0,3,2,6],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c16,(.cut 0)),0),((c17,(.cut 0)),1),((c18,(.cut 0)),2),((c19,(.cut 0)),3),((c20,(.cut 0)),4),((c21,(.cut 0)),5),((c22,(.cut 0)),6),((c23,(.cut 0)),7),((c24,(.cut 0)),2),((c25,(.cut 0)),3),((c26,(.cut 0)),10),((c27,(.cut 0)),11),((c28,(.cut 0)),12),((c29,(.cut 0)),13),((c30,(.cut 0)),14),((c31,(.cut 0)),15)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C16To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C16To31.rejects
