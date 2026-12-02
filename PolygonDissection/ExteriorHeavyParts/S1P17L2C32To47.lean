import PolygonDissection.ExteriorHeavyParts.S1P17L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C32To47
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨10304,1,56832⟩,⟨4128,2,3120⟩,⟨17032,1,45516⟩,⟨1303,1,25596⟩]
def c33 : List Block := [⟨704,1,53696⟩,⟨4128,2,3120⟩,⟨26632,1,48652⟩,⟨1303,1,25596⟩]
def c34 : List Block := [⟨8768,1,55680⟩,⟨20512,2,44080⟩,⟨2178,1,30275⟩,⟨1309,1,1011⟩]
def c35 : List Block := [⟨4160,2,52224⟩,⟨25120,1,47536⟩,⟨2178,1,30275⟩,⟨1309,1,1011⟩]
def c36 : List Block := [⟨8768,1,55680⟩,⟨18592,1,46704⟩,⟨4098,2,27651⟩,⟨1309,1,1011⟩]
def c37 : List Block := [⟨2240,1,54848⟩,⟨25120,1,47536⟩,⟨4098,2,27651⟩,⟨1309,1,1011⟩]
def c38 : List Block := [⟨16384,2,40960⟩,⟨8736,1,6576⟩,⟨6338,1,47683⟩,⟨1309,1,1011⟩]
def c39 : List Block := [⟨4160,2,52224⟩,⟨18592,1,46704⟩,⟨8706,1,31107⟩,⟨1309,1,1011⟩]
def c40 : List Block := [⟨2240,1,54848⟩,⟨20512,2,44080⟩,⟨8706,1,31107⟩,⟨1309,1,1011⟩]
def c41 : List Block := [⟨16384,2,40960⟩,⟨2208,1,5744⟩,⟨12866,1,46467⟩,⟨1309,1,1011⟩]
def c42 : List Block := [⟨8768,1,55680⟩,⟨20488,2,44044⟩,⟨2178,1,30275⟩,⟨1333,1,975⟩]
def c43 : List Block := [⟨4160,2,52224⟩,⟨25096,1,47500⟩,⟨2178,1,30275⟩,⟨1333,1,975⟩]
def c44 : List Block := [⟨8768,1,55680⟩,⟨18568,1,46668⟩,⟨4098,2,27651⟩,⟨1333,1,975⟩]
def c45 : List Block := [⟨2240,1,54848⟩,⟨25096,1,47500⟩,⟨4098,2,27651⟩,⟨1333,1,975⟩]
def c46 : List Block := [⟨16384,2,40960⟩,⟨8712,1,6540⟩,⟨6338,1,47683⟩,⟨1333,1,975⟩]
def c47 : List Block := [⟨4160,2,52224⟩,⟨18568,1,46668⟩,⟨8706,1,31107⟩,⟨1333,1,975⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,4,0,4,0,3,5,3,4],.palette #[0,0,0,1,0,2,3,1,0,1,0,4,5,4,6],.palette #[0,0,0,1,0,2,3,4,5,4,5,6,7,6,1],.dual ⟨#[0,0,0,0,0,0,0,0],1⟩,.dual ⟨#[0,0,0,0,0,0,0,0],16⟩,.palette #[0,0,0,1,0,2,3,3,0,3,0,4,5,4,4],.palette #[0,0,0,1,0,2,3,4,0,4,0,1,5,1,6],.palette #[0,1,0,0,0,2,3,3,4,5,4,3,6,1,6],.palette #[0,1,0,0,0,2,3,4,0,1,0,4,5,6,7],.palette #[0,1,0,0,0,2,3,4,5,6,5,4,7,8,9],.palette #[0,1,0,2,0,3,4,4,0,1,0,4,5,1,5],.palette #[0,1,0,0,0,2,3,1,0,4,0,1,5,3,5],.palette #[0,1,0,0,0,2,3,1,0,2,0,1,3,4,4],.palette #[0,1,0,0,0,2,3,2,0,4,0,2,1,3,2],.palette #[0,1,0,0,0,2,3,3,0,2,0,3,1,4,4],.palette #[0,1,0,0,0,2,1,1,0,2,0,1,1,3,4],.dual ⟨#[-1,0,-1,1,1,-1,1,-1],0⟩,.palette #[0,1,0,2,0,0,3,1,0,4,0,1,5,3,5],.palette #[0,1,0,2,0,0,3,1,0,2,0,1,3,4,4],.palette #[0,1,0,2,0,0,3,2,0,4,0,2,1,3,2],.palette #[0,1,0,2,0,0,3,3,0,2,0,3,1,4,4],.palette #[0,1,0,2,0,0,1,1,0,2,0,1,1,3,4],.dual ⟨#[-1,-1,0,1,1,-1,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c32,(.cut 1)),0),((c32,(.cut 3)),1),((c32,(.cut 5)),2),((c32,.anchor),3),((c32,.half),4),((c33,(.cut 1)),5),((c33,(.cut 3)),6),((c33,(.cut 5)),2),((c33,.anchor),3),((c33,.half),4),((c40,(.cut 1)),7),((c40,(.cut 3)),8),((c40,(.cut 5)),9),((c40,.anchor),10),((c40,.half),4),((c34,(.cut 0)),11),((c35,(.cut 0)),12),((c36,(.cut 0)),13),((c37,(.cut 0)),14),((c38,(.cut 0)),15),((c39,(.cut 0)),16),((c41,(.cut 0)),16),((c42,(.cut 0)),17),((c43,(.cut 0)),18),((c44,(.cut 0)),19),((c45,(.cut 0)),20),((c46,(.cut 0)),21),((c47,(.cut 0)),22)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C32To47
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L2.C32To47.rejects
