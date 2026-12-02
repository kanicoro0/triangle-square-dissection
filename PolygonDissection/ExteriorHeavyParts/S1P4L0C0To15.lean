import PolygonDissection.ExteriorHeavyParts.S1P4L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C0To15
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨1674,1,53967⟩,⟨16661,1,255⟩]
def c1 : List Block := [⟨4160,2,52224⟩,⟨10272,1,7728⟩,⟨1674,1,53967⟩,⟨16661,1,255⟩]
def c2 : List Block := [⟨10272,1,7728⟩,⟨4104,2,44044⟩,⟨1730,1,45763⟩,⟨16661,1,255⟩]
def c3 : List Block := [⟨4128,2,3120⟩,⟨10248,1,48652⟩,⟨1730,1,45763⟩,⟨16661,1,255⟩]
def c4 : List Block := [⟨9280,1,56064⟩,⟨4104,2,44044⟩,⟨2722,1,30707⟩,⟨16661,1,255⟩]
def c5 : List Block := [⟨4160,2,52224⟩,⟨9224,1,47884⟩,⟨2722,1,30707⟩,⟨16661,1,255⟩]
def c6 : List Block := [⟨10272,1,7728⟩,⟨1736,1,29388⟩,⟨4098,2,27651⟩,⟨16661,1,255⟩]
def c7 : List Block := [⟨9280,1,56064⟩,⟨2728,1,47100⟩,⟨4098,2,27651⟩,⟨16661,1,255⟩]
def c8 : List Block := [⟨2784,1,55280⟩,⟨9224,1,47884⟩,⟨4098,2,27651⟩,⟨16661,1,255⟩]
def c9 : List Block := [⟨4160,2,52224⟩,⟨2728,1,47100⟩,⟨9218,1,31491⟩,⟨16661,1,255⟩]
def c10 : List Block := [⟨2784,1,55280⟩,⟨4104,2,44044⟩,⟨9218,1,31491⟩,⟨16661,1,255⟩]
def c11 : List Block := [⟨4128,2,3120⟩,⟨1736,1,29388⟩,⟨10242,1,32259⟩,⟨16661,1,255⟩]
def c12 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨1418,1,54159⟩,⟨16917,1,447⟩]
def c13 : List Block := [⟨4160,2,52224⟩,⟨10272,1,7728⟩,⟨1418,1,54159⟩,⟨16917,1,447⟩]
def c14 : List Block := [⟨10272,1,7728⟩,⟨4104,2,44044⟩,⟨1474,1,45955⟩,⟨16917,1,447⟩]
def c15 : List Block := [⟨4128,2,3120⟩,⟨10248,1,48652⟩,⟨1474,1,45955⟩,⟨16917,1,447⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,1,3,1,4,1,3,1,2,3,5],.palette #[0,1,0,2,0,1,3,1,0,1,4,1,5,4,6],.palette #[0,1,0,2,0,1,3,4,5,4,6,4,7,6,8],.dual ⟨#[-1,0,1,1,-1,1,-1,-1],211⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,2,0,2,3,2,4,2,3,2,1,3,5],.palette #[0,1,0,2,0,2,3,2,0,2,4,2,5,4,6],.palette #[0,1,0,2,0,2,3,4,5,4,6,4,7,6,8],.dual ⟨#[0,-1,1,1,-1,1,-1,-1],236⟩,.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[-1,1,0,1,-1,0,-1,-1],0⟩,.pivot 14 [(⟨9,14,true⟩,10),(⟨12,14,false⟩,10)],.palette #[0,1,0,1,0,2,3,1,0,1,1,4,5,4,6],.palette #[0,1,0,2,0,3,1,1,0,1,1,4,5,4,6],.palette #[0,1,0,2,0,3,2,2,0,2,2,4,5,4,6],.palette #[0,1,0,1,0,2,3,1,1,0,1,4,5,4,6],.palette #[0,1,0,2,0,3,1,1,1,0,1,4,5,4,6]]
private def rows : List (Job × Nat) := [((c4,(.cut 1)),0),((c4,(.cut 3)),1),((c4,(.cut 5)),2),((c4,.anchor),3),((c4,.half),4),((c7,(.cut 1)),5),((c7,(.cut 3)),6),((c7,(.cut 5)),7),((c7,.anchor),8),((c7,.half),9),((c0,(.cut 0)),11),((c1,(.cut 0)),12),((c2,(.cut 0)),13),((c3,(.cut 0)),4),((c5,(.cut 0)),4),((c6,(.cut 0)),14),((c8,(.cut 0)),4),((c9,(.cut 0)),9),((c10,(.cut 0)),9),((c11,(.cut 0)),9),((c12,(.cut 0)),11),((c13,(.cut 0)),15),((c14,(.cut 0)),16),((c15,(.cut 0)),4)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C0To15
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C0To15.rejects
