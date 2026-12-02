import PolygonDissection.ExteriorHeavyParts.S1P4L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C16To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨9568,1,56304⟩,⟨4104,2,44044⟩,⟨2178,1,30275⟩,⟨16917,1,447⟩]
def c17 : List Block := [⟨4160,2,52224⟩,⟨9512,1,48124⟩,⟨2178,1,30275⟩,⟨16917,1,447⟩]
def c18 : List Block := [⟨10272,1,7728⟩,⟨1480,1,29580⟩,⟨4098,2,27651⟩,⟨16917,1,447⟩]
def c19 : List Block := [⟨9568,1,56304⟩,⟨2184,1,46668⟩,⟨4098,2,27651⟩,⟨16917,1,447⟩]
def c20 : List Block := [⟨2240,1,54848⟩,⟨9512,1,48124⟩,⟨4098,2,27651⟩,⟨16917,1,447⟩]
def c21 : List Block := [⟨4160,2,52224⟩,⟨2184,1,46668⟩,⟨9506,1,31731⟩,⟨16917,1,447⟩]
def c22 : List Block := [⟨2240,1,54848⟩,⟨4104,2,44044⟩,⟨9506,1,31731⟩,⟨16917,1,447⟩]
def c23 : List Block := [⟨4128,2,3120⟩,⟨1480,1,29580⟩,⟨10242,1,32259⟩,⟨16917,1,447⟩]
def c24 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨520,2,41356⟩,⟨258,2,24771⟩,⟨20501,1,3135⟩]
def c25 : List Block := [⟨576,2,49536⟩,⟨10272,1,7728⟩,⟨1160,1,45900⟩,⟨258,2,24771⟩,⟨20501,1,3135⟩]
def c26 : List Block := [⟨10848,1,57264⟩,⟨1160,1,45900⟩,⟨258,2,24771⟩,⟨20501,1,3135⟩]
def c27 : List Block := [⟨10272,1,7728⟩,⟨1736,1,29388⟩,⟨258,2,24771⟩,⟨20501,1,3135⟩]
def c28 : List Block := [⟨1216,1,54080⟩,⟨10792,1,49084⟩,⟨258,2,24771⟩,⟨20501,1,3135⟩]
def c29 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨264,2,41164⟩,⟨514,2,24963⟩,⟨20501,1,3135⟩]
def c30 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨1160,1,45900⟩,⟨514,2,24963⟩,⟨20501,1,3135⟩]
def c31 : List Block := [⟨10592,1,57072⟩,⟨1160,1,45900⟩,⟨514,2,24963⟩,⟨20501,1,3135⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,2,3,3,2,4,2,3,1,2,5],.palette #[0,1,0,2,0,2,3,4,2,0,2,4,5,2,6],.palette #[0,1,0,2,0,2,3,4,5,6,5,4,7,5,8],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],428⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[0,1,0,2,0,1,3,3,1,4,1,3,2,1,5],.palette #[0,1,0,2,0,1,3,4,1,0,1,4,5,1,6],.palette #[0,1,0,2,0,1,3,4,5,6,5,4,7,5,8],.dual ⟨#[-1,0,1,1,-1,1,-1,-1],403⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,2,0,2,3,3,1,2,3,2,4,2,5],.palette #[0,1,0,2,0,2,3,4,5,2,4,2,0,2,6],.palette #[0,1,0,2,0,2,3,4,5,6,4,6,7,6,8],.palette #[0,1,0,2,3,2,4,4,1,2,4,2,3,2,5],.dual ⟨#[0,-1,-1,0,0,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,13),(⟨2,10,true⟩,14),(⟨2,11,false⟩,14)],.palette #[0,1,0,2,0,3,2,2,2,0,2,4,5,4,6],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c20,(.cut 1)),0),((c20,(.cut 3)),1),((c20,(.cut 5)),2),((c20,.anchor),3),((c20,.half),4),((c22,(.cut 1)),5),((c22,(.cut 3)),6),((c22,(.cut 5)),7),((c22,.anchor),8),((c22,.half),9),((c28,(.cut 1)),10),((c28,(.cut 3)),11),((c28,(.cut 5)),12),((c28,.anchor),15),((c28,.half),4),((c16,(.cut 0)),4),((c17,(.cut 0)),4),((c18,(.cut 0)),16),((c19,(.cut 0)),9),((c21,(.cut 0)),9),((c23,(.cut 0)),4),((c24,(.cut 0)),17),((c25,(.cut 0)),9),((c26,(.cut 0)),9),((c27,(.cut 0)),9),((c29,(.cut 0)),17),((c30,(.cut 0)),9),((c31,(.cut 0)),9)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C16To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C16To31.rejects
