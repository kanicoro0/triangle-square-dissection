import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C0To15
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨16384,2,40960⟩,⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c1 : List Block := [⟨26656,1,48688⟩,⟨4104,2,3084⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c2 : List Block := [⟨16384,2,40960⟩,⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c3 : List Block := [⟨20512,2,44080⟩,⟨10248,1,7692⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c4 : List Block := [⟨16384,2,40960⟩,⟨14376,1,4668⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c5 : List Block := [⟨10272,1,7728⟩,⟨20488,2,44044⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c6 : List Block := [⟨4128,2,3120⟩,⟨26632,1,48652⟩,⟨1474,1,45955⟩,⟨533,1,447⟩]
def c7 : List Block := [⟨20512,2,44080⟩,⟨9544,1,56268⟩,⟨2178,1,30275⟩,⟨533,1,447⟩]
def c8 : List Block := [⟨9568,1,56304⟩,⟨20488,2,44044⟩,⟨2178,1,30275⟩,⟨533,1,447⟩]
def c9 : List Block := [⟨4160,2,52224⟩,⟨25896,1,48124⟩,⟨2178,1,30275⟩,⟨533,1,447⟩]
def c10 : List Block := [⟨16384,2,40960⟩,⟨12456,1,1148⟩,⟨3394,1,42435⟩,⟨533,1,447⟩]
def c11 : List Block := [⟨18592,1,46704⟩,⟨9544,1,56268⟩,⟨4098,2,27651⟩,⟨533,1,447⟩]
def c12 : List Block := [⟨17888,1,29616⟩,⟨10248,1,7692⟩,⟨4098,2,27651⟩,⟨533,1,447⟩]
def c13 : List Block := [⟨10272,1,7728⟩,⟨17864,1,29580⟩,⟨4098,2,27651⟩,⟨533,1,447⟩]
def c14 : List Block := [⟨9568,1,56304⟩,⟨18568,1,46668⟩,⟨4098,2,27651⟩,⟨533,1,447⟩]
def c15 : List Block := [⟨2240,1,54848⟩,⟨25896,1,48124⟩,⟨4098,2,27651⟩,⟨533,1,447⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,2,3,3,4,5,4,3,1,4,4],.palette #[0,1,0,2,0,2,3,4,2,0,2,4,5,2,6],.palette #[0,1,0,2,0,2,3,4,5,6,5,4,7,5,8],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],428⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.palette #[0,1,0,2,0,3,1,1,1,0,1,4,5,4,6],.palette #[0,1,0,2,0,3,1,1,1,0,1,4,5,4,4],.palette #[0,1,0,2,0,2,1,1,1,0,1,3,3,3,4],.palette #[0,1,0,2,0,2,1,3,1,0,1,1,3,3,4],.palette #[0,1,0,2,0,3,2,4,2,0,2,4,1,2,4],.palette #[0,1,0,2,0,3,3,3,3,0,3,4,5,4,3],.palette #[0,1,0,2,0,3,2,2,2,0,2,4,5,4,2],.palette #[0,1,0,2,0,3,3,4,3,0,3,4,1,3,4]]
private def rows : List (Job × Nat) := [((c15,(.cut 1)),0),((c15,(.cut 3)),1),((c15,(.cut 5)),2),((c15,.anchor),3),((c15,.half),4),((c0,(.cut 0)),5),((c1,(.cut 0)),6),((c2,(.cut 0)),5),((c3,(.cut 0)),5),((c4,(.cut 0)),7),((c5,(.cut 0)),5),((c6,(.cut 0)),6),((c7,(.cut 0)),4),((c8,(.cut 0)),4),((c9,(.cut 0)),4),((c10,(.cut 0)),8),((c11,(.cut 0)),9),((c12,(.cut 0)),10),((c13,(.cut 0)),11),((c14,(.cut 0)),12)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C0To15
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C0To15.rejects
