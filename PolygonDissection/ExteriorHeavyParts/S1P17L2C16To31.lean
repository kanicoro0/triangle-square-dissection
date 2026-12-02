import PolygonDissection.ExteriorHeavyParts.S1P17L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C16To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨16384,2,40960⟩,⟨8616,1,2236⟩,⟨6722,1,43907⟩,⟨1045,1,831⟩]
def c17 : List Block := [⟨4160,2,52224⟩,⟨18976,1,42928⟩,⟨8586,1,26767⟩,⟨1045,1,831⟩]
def c18 : List Block := [⟨2624,1,51072⟩,⟨20512,2,44080⟩,⟨8586,1,26767⟩,⟨1045,1,831⟩]
def c19 : List Block := [⟨4160,2,52224⟩,⟨18952,1,42892⟩,⟨8610,1,26803⟩,⟨1045,1,831⟩]
def c20 : List Block := [⟨2624,1,51072⟩,⟨20488,2,44044⟩,⟨8610,1,26803⟩,⟨1045,1,831⟩]
def c21 : List Block := [⟨2624,1,51072⟩,⟨16672,2,41200⟩,⟨12426,1,25679⟩,⟨1045,1,831⟩]
def c22 : List Block := [⟨320,2,49344⟩,⟨18976,1,42928⟩,⟨12426,1,25679⟩,⟨1045,1,831⟩]
def c23 : List Block := [⟨2624,1,51072⟩,⟨16648,2,41164⟩,⟨12450,1,25715⟩,⟨1045,1,831⟩]
def c24 : List Block := [⟨320,2,49344⟩,⟨18952,1,42892⟩,⟨12450,1,25715⟩,⟨1045,1,831⟩]
def c25 : List Block := [⟨16384,2,40960⟩,⟨2592,1,1968⟩,⟨12746,1,42127⟩,⟨1045,1,831⟩]
def c26 : List Block := [⟨16384,2,40960⟩,⟨2568,1,1932⟩,⟨12770,1,42163⟩,⟨1045,1,831⟩]
def c27 : List Block := [⟨4448,2,52464⟩,⟨2568,1,1932⟩,⟨24706,1,51267⟩,⟨1045,1,831⟩]
def c28 : List Block := [⟨2624,1,51072⟩,⟨4392,2,3324⟩,⟨24706,1,51267⟩,⟨1045,1,831⟩]
def c29 : List Block := [⟨2592,1,1968⟩,⟨4424,2,52428⟩,⟨24706,1,51267⟩,⟨1045,1,831⟩]
def c30 : List Block := [⟨10304,1,56832⟩,⟨17056,1,45552⟩,⟨4104,2,3084⟩,⟨1303,1,25596⟩]
def c31 : List Block := [⟨704,1,53696⟩,⟨26656,1,48688⟩,⟨4104,2,3084⟩,⟨1303,1,25596⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,4,0,4,0,3,5,3,4],.palette #[0,0,0,1,0,2,3,2,0,2,0,4,5,4,6],.palette #[0,0,0,1,0,2,3,4,5,4,5,6,7,6,2],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,0,0,1,0,2,3,3,0,3,0,4,5,4,4],.palette #[0,0,0,1,0,2,3,4,0,4,0,2,5,2,6],.palette #[0,1,0,2,0,2,1,3,3,1,0,1,1,3,4],.dual ⟨#[-1,1,-1,0,1,0,0,0],0⟩,.palette #[0,1,0,1,0,2,3,1,1,3,4,3,5,1,5],.dual ⟨#[-1,-1,1,0,1,0,0,0],0⟩,.palette #[0,1,0,2,0,1,3,1,1,3,4,3,5,1,5],.palette #[0,1,0,1,0,2,3,1,4,3,5,3,1,1,4],.dual ⟨#[-1,1,-1,-1,1,1,-1,-1],0⟩,.palette #[0,1,0,2,0,1,3,1,4,3,5,3,1,1,4],.dual ⟨#[-1,-1,1,-1,1,1,-1,-1],0⟩,.dual ⟨#[-1,1,-1,0,1,0,0,-1],0⟩,.dual ⟨#[-1,-1,1,0,1,0,0,-1],0⟩,.palette #[0,1,0,2,0,2,3,1,4,5,6,5,4,1,1]]
private def rows : List (Job × Nat) := [((c30,(.cut 1)),0),((c30,(.cut 3)),1),((c30,(.cut 5)),2),((c30,.anchor),3),((c30,.half),4),((c31,(.cut 1)),5),((c31,(.cut 3)),6),((c31,(.cut 5)),2),((c31,.anchor),3),((c31,.half),4),((c16,(.cut 0)),7),((c17,(.cut 0)),8),((c18,(.cut 0)),9),((c19,(.cut 0)),10),((c20,(.cut 0)),11),((c21,(.cut 0)),12),((c22,(.cut 0)),13),((c23,(.cut 0)),14),((c24,(.cut 0)),15),((c25,(.cut 0)),16),((c26,(.cut 0)),17),((c27,(.cut 0)),3),((c28,(.cut 0)),18),((c29,(.cut 0)),3)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C16To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C16To31.rejects
