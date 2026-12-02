import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.O0To103
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨32768,2,40960⟩,⟨24768,1,43072⟩,⟨4392,2,3324⟩,⟨2562,1,1923⟩,⟨1045,1,831⟩]
def c2 : List Block := [⟨57536,1,2112⟩,⟨4392,2,3324⟩,⟨2562,1,1923⟩,⟨1045,1,831⟩]
def c3 : List Block := [⟨57504,1,51312⟩,⟨4424,2,52428⟩,⟨2562,1,1923⟩,⟨1045,1,831⟩]
def c4 : List Block := [⟨41152,1,26688⟩,⟨20776,2,27900⟩,⟨2562,1,1923⟩,⟨1045,1,831⟩]
def c5 : List Block := [⟨32768,2,40960⟩,⟨29160,1,42172⟩,⟨2562,1,1923⟩,⟨1045,1,831⟩]
def c12 : List Block := [⟨41152,1,26688⟩,⟨18976,1,26544⟩,⟨4362,2,3279⟩,⟨1045,1,831⟩]
def c14 : List Block := [⟨2624,1,51072⟩,⟨57504,1,51312⟩,⟨4362,2,3279⟩,⟨1045,1,831⟩]
def c23 : List Block := [⟨32768,2,40960⟩,⟨24768,1,43072⟩,⟨6954,1,2943⟩,⟨1045,1,831⟩]
def c25 : List Block := [⟨32768,2,40960⟩,⟨23136,1,43952⟩,⟨8586,1,2191⟩,⟨1045,1,831⟩]
def c29 : List Block := [⟨36896,2,44080⟩,⟨18952,1,26508⟩,⟨8642,1,51331⟩,⟨1045,1,831⟩]
def c43 : List Block := [⟨2624,1,51072⟩,⟨45224,1,42108⟩,⟨16642,2,24771⟩,⟨1045,1,831⟩]
def c49 : List Block := [⟨4160,2,52224⟩,⟨41384,1,43196⟩,⟨18946,1,26499⟩,⟨1045,1,831⟩]
def c98 : List Block := [⟨32768,2,40960⟩,⟨29280,1,46512⟩,⟨2184,1,5708⟩,⟨1303,1,1020⟩]
def c100 : List Block := [⟨32768,2,40960⟩,⟨22752,1,47728⟩,⟨8712,1,6540⟩,⟨1303,1,1020⟩]
def c102 : List Block := [⟨8768,1,55680⟩,⟨36896,2,44080⟩,⟨18568,1,30284⟩,⟨1303,1,1020⟩]
def c103 : List Block := [⟨4160,2,52224⟩,⟨41504,1,47536⟩,⟨18568,1,30284⟩,⟨1303,1,1020⟩]
def covers := [c0,c2,c3,c4,c5,c12,c14,c23,c25,c29,c43,c49,c98,c100,c102,c103]
private def nodes : Array Node := #[.palette #[0,1,2,3,0,4,5,5,5,6,7,6,8,5,6,8],.palette #[0,1,0,2,0,3,4,5,5,2,0,2,6,5,7,8],.palette #[0,1,2,3,0,4,5,6,6,7,8,9,10,6,11,12],.palette #[0,1,0,2,0,3,4,5,4,2,0,2,6,4,2,6],.palette #[0,1,2,3,2,4,5,5,5,3,2,3,6,5,3,6],.dual ⟨#[-1,0,0,-1,1,1,-1,-1],0⟩,.dual ⟨#[-1,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,4,5,4,1,0,1,4,5,5,5],.dual ⟨#[-1,0,0,0,1,0,0,0],0⟩,.palette #[0,1,0,2,0,2,3,3,3,1,0,1,3,3,3,4],.palette #[0,1,0,1,0,2,3,3,4,2,0,2,4,3,5,3],.palette #[0,1,0,1,0,2,3,4,5,6,7,6,5,4,4,4],.dual ⟨#[0,0,0,-1,0,1,-1,-1],0⟩,.palette #[0,1,0,1,0,2,2,3,3,2,0,2,2,3,2,4],.palette #[0,1,0,2,0,2,3,4,5,3,6,3,4,4,5,4],.palette #[0,1,0,2,0,2,3,4,4,1,0,1,3,4,1,4],.palette #[0,0,0,1,0,2,3,1,0,2,0,1,3,3,3,4],.palette #[0,0,0,1,0,2,2,2,0,1,0,2,2,3,2,4],.palette #[0,0,0,1,0,2,3,1,0,4,0,1,5,3,1,5],.palette #[0,0,0,1,0,2,3,1,0,2,0,1,3,4,1,4]]
private def rows : List (Job × Nat) := [((c29,(.cut 1)),0),((c29,(.cut 3)),1),((c29,(.cut 5)),2),((c29,.anchor),3),((c29,.half),4),((c0,(.cut 0)),5),((c2,(.cut 0)),6),((c3,(.cut 0)),7),((c4,(.cut 0)),8),((c5,(.cut 0)),9),((c12,(.cut 0)),10),((c14,(.cut 0)),11),((c23,(.cut 0)),12),((c25,(.cut 0)),13),((c43,(.cut 0)),14),((c49,(.cut 0)),15),((c98,(.cut 0)),16),((c100,(.cut 0)),17),((c102,(.cut 0)),18),((c103,(.cut 0)),19)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.O0To103
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.O0To103.rejects
