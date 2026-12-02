import PolygonDissection.ExteriorHeavyParts.S1P4L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C48To63
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c48 : List Block := [⟨544,2,432⟩,⟨10248,1,48652⟩,⟨1474,1,45955⟩,⟨20501,1,3135⟩]
def c49 : List Block := [⟨10304,1,56832⟩,⟨288,2,240⟩,⟨1674,1,53967⟩,⟨20501,1,3135⟩]
def c50 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨1674,1,53967⟩,⟨20501,1,3135⟩]
def c51 : List Block := [⟨10272,1,7728⟩,⟨264,2,41164⟩,⟨1730,1,45763⟩,⟨20501,1,3135⟩]
def c52 : List Block := [⟨288,2,240⟩,⟨10248,1,48652⟩,⟨1730,1,45763⟩,⟨20501,1,3135⟩]
def c53 : List Block := [⟨1184,1,4976⟩,⟨840,2,24908⟩,⟨10242,1,32259⟩,⟨20501,1,3135⟩]
def c54 : List Block := [⟨544,2,432⟩,⟨1480,1,29580⟩,⟨10242,1,32259⟩,⟨20501,1,3135⟩]
def c55 : List Block := [⟨288,2,240⟩,⟨1736,1,29388⟩,⟨10242,1,32259⟩,⟨20501,1,3135⟩]
def c56 : List Block := [⟨1216,1,54080⟩,⟨520,2,41356⟩,⟨10530,1,32499⟩,⟨20501,1,3135⟩]
def c57 : List Block := [⟨576,2,49536⟩,⟨1160,1,45900⟩,⟨10530,1,32499⟩,⟨20501,1,3135⟩]
def c58 : List Block := [⟨1216,1,54080⟩,⟨264,2,41164⟩,⟨10786,1,32691⟩,⟨20501,1,3135⟩]
def c59 : List Block := [⟨320,2,49344⟩,⟨1160,1,45900⟩,⟨10786,1,32691⟩,⟨20501,1,3135⟩]
def c60 : List Block := [⟨9280,1,56064⟩,⟨2208,1,5744⟩,⟨520,2,41356⟩,⟨20759,1,27900⟩]
def c61 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨520,2,41356⟩,⟨20759,1,27900⟩]
def c62 : List Block := [⟨576,2,49536⟩,⟨10272,1,7728⟩,⟨1160,1,45900⟩,⟨20759,1,27900⟩]
def c63 : List Block := [⟨576,2,49536⟩,⟨2208,1,5744⟩,⟨9224,1,47884⟩,⟨20759,1,27900⟩]
def covers := [c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,1,3,3,1,2,3,1,4,1,5],.palette #[0,1,0,2,0,1,3,4,1,5,4,1,0,1,6],.palette #[0,1,0,2,0,1,3,4,5,6,4,5,7,5,8],.palette #[0,1,2,3,2,1,4,4,1,3,4,1,0,1,5],.dual ⟨#[-1,0,-1,0,0,1,0,0],0⟩,.pivot 1 [(⟨1,4,true⟩,3),(⟨1,10,false⟩,4),(⟨1,11,true⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,2,0,1,3,3,2,1,3,1,4,1,5],.palette #[0,1,0,2,0,1,3,4,5,1,4,1,0,1,6],.palette #[0,1,0,2,0,1,3,4,5,6,4,6,7,6,8],.palette #[0,1,2,3,2,1,4,4,3,1,4,1,0,1,5],.pivot 1 [(⟨1,4,true⟩,10),(⟨1,10,false⟩,4),(⟨1,11,true⟩,4)],.palette #[0,0,0,1,0,2,3,4,0,1,3,4,0,3,5],.palette #[0,0,0,1,0,2,3,2,0,1,4,2,0,4,5],.palette #[0,0,0,1,0,2,3,4,5,6,7,4,5,7,8],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,1],0⟩,.palette #[0,0,0,1,0,2,3,3,0,1,3,4,5,4,6],.palette #[0,0,0,1,0,2,3,4,0,1,4,2,0,2,5],.palette #[0,0,0,1,0,2,3,4,5,6,4,7,8,7,9],.palette #[0,1,0,1,0,2,3,1,4,1,1,3,5,3,6],.dual ⟨#[-1,1,-1,0,-1,1,1,0],0⟩,.palette #[0,1,0,2,0,3,2,4,2,2,4,1,0,1,5],.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c56,(.cut 1)),0),((c56,(.cut 3)),1),((c56,(.cut 5)),2),((c56,.anchor),5),((c56,.half),6),((c58,(.cut 1)),7),((c58,(.cut 3)),8),((c58,(.cut 5)),9),((c58,.anchor),11),((c58,.half),6),((c60,(.cut 1)),12),((c60,(.cut 3)),13),((c60,(.cut 5)),14),((c60,.anchor),15),((c60,.half),16),((c61,(.cut 1)),17),((c61,(.cut 3)),18),((c61,(.cut 5)),19),((c61,.anchor),15),((c61,.half),16),((c48,(.cut 0)),15),((c49,(.cut 0)),20),((c50,(.cut 0)),21),((c51,(.cut 0)),15),((c52,(.cut 0)),15),((c53,(.cut 0)),22),((c54,(.cut 0)),6),((c55,(.cut 0)),6),((c57,(.cut 0)),6),((c59,(.cut 0)),6),((c62,(.cut 0)),23),((c63,(.cut 0)),23)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C48To63
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L0.C48To63.rejects
