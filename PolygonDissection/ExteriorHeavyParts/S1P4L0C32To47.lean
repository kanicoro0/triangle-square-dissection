import PolygonDissection.ExteriorHeavyParts.S1P4L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C32To47
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨10272,1,7728⟩,⟨1480,1,29580⟩,⟨514,2,24963⟩,⟨20501,1,3135⟩]
def c33 : List Block := [⟨1216,1,54080⟩,⟨10536,1,48892⟩,⟨514,2,24963⟩,⟨20501,1,3135⟩]
def c34 : List Block := [⟨10304,1,56832⟩,⟨1184,1,4976⟩,⟨778,2,49487⟩,⟨20501,1,3135⟩]
def c35 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨778,2,49487⟩,⟨20501,1,3135⟩]
def c36 : List Block := [⟨10272,1,7728⟩,⟨1160,1,45900⟩,⟨834,2,41283⟩,⟨20501,1,3135⟩]
def c37 : List Block := [⟨1184,1,4976⟩,⟨10248,1,48652⟩,⟨834,2,41283⟩,⟨20501,1,3135⟩]
def c38 : List Block := [⟨576,2,49536⟩,⟨10272,1,7728⟩,⟨264,2,41164⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c39 : List Block := [⟨10848,1,57264⟩,⟨264,2,41164⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c40 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨520,2,41356⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c41 : List Block := [⟨10592,1,57072⟩,⟨520,2,41356⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c42 : List Block := [⟨10272,1,7728⟩,⟨840,2,24908⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c43 : List Block := [⟨576,2,49536⟩,⟨10536,1,48892⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c44 : List Block := [⟨320,2,49344⟩,⟨10792,1,49084⟩,⟨1154,1,29507⟩,⟨20501,1,3135⟩]
def c45 : List Block := [⟨10304,1,56832⟩,⟨544,2,432⟩,⟨1418,1,54159⟩,⟨20501,1,3135⟩]
def c46 : List Block := [⟨576,2,49536⟩,⟨10272,1,7728⟩,⟨1418,1,54159⟩,⟨20501,1,3135⟩]
def c47 : List Block := [⟨10272,1,7728⟩,⟨520,2,41356⟩,⟨1474,1,45955⟩,⟨20501,1,3135⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,2,3,3,2,1,3,2,4,2,5],.palette #[0,1,0,2,0,2,3,4,2,5,4,2,0,2,6],.palette #[0,1,0,2,0,2,3,4,5,6,4,5,7,5,8],.palette #[0,1,0,2,3,2,4,4,2,1,4,2,3,2,5],.dual ⟨#[0,-1,-1,0,0,1,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,3),(⟨2,10,true⟩,4),(⟨2,11,false⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,1,0,2,3,4,1,1,4,5,6,5,7],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.palette #[0,1,0,2,0,3,1,4,1,1,4,2,0,2,5],.palette #[0,1,0,1,0,2,3,1,1,4,1,3,5,3,6],.dual ⟨#[-1,1,-1,0,-1,1,1,0],0⟩]
private def rows : List (Job × Nat) := [((c33,(.cut 1)),0),((c33,(.cut 3)),1),((c33,(.cut 5)),2),((c33,.anchor),5),((c33,.half),6),((c32,(.cut 0)),7),((c34,(.cut 0)),8),((c35,(.cut 0)),9),((c36,(.cut 0)),7),((c37,(.cut 0)),10),((c38,(.cut 0)),6),((c39,(.cut 0)),6),((c40,(.cut 0)),6),((c41,(.cut 0)),6),((c42,(.cut 0)),6),((c43,(.cut 0)),6),((c44,(.cut 0)),6),((c45,(.cut 0)),11),((c46,(.cut 0)),12),((c47,(.cut 0)),6)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C32To47
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C32To47.rejects
