import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.L3To116
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c3 : List Block := [⟨37920,1,167728⟩,⟨8200,2,24588⟩,⟨642,1,2499⟩,⟨18773,1,190207⟩]
def c8 : List Block := [⟨40992,2,188464⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨18773,1,190207⟩]
def c10 : List Block := [⟨37408,1,167344⟩,⟨8200,2,24588⟩,⟨1154,1,2883⟩,⟨18773,1,190207⟩]
def c24 : List Block := [⟨33440,1,166384⟩,⟨8200,2,24588⟩,⟨5122,1,3843⟩,⟨18773,1,190207⟩]
def c61 : List Block := [⟨37920,1,167728⟩,⟨648,1,2508⟩,⟨258,2,12483⟩,⟨26709,1,177727⟩]
def c73 : List Block := [⟨32768,2,163840⟩,⟨5152,1,3888⟩,⟨906,1,14607⟩,⟨26709,1,177727⟩]
def c91 : List Block := [⟨32768,2,163840⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,165628⟩]
def c104 : List Block := [⟨16416,2,217136⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨43349,1,218879⟩]
def c116 : List Block := [⟨8224,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,26367⟩]
def covers := [c3,c8,c10,c24,c61,c73,c91,c104,c116]
private def nodes : Array Node := #[.palette #[0,1,2,3,2,4,5,6,7,8,6,7,8,9,7,8],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[0,1,0,2,0,3,4,5,0,6,5,0,6,2,0,3],.palette #[0,1,0,2,0,3,4,1,0,3,1,0,3,5,0,6],.palette #[0,1,2,3,2,4,5,6,2,7,6,2,7,3,2,7],.palette #[0,1,0,2,0,3,4,1,0,3,1,0,3,2,0,5],.palette #[0,1,0,2,0,3,4,5,0,6,5,0,6,7,0,3],.dual ⟨#[0,0,0,0,0,0,0,0,0],256⟩,.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],32⟩,.dual ⟨#[0,-1,1,0,-1,0,1,-1,-1],16⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1,-1],0⟩,.pivot 15 [(⟨4,15,false⟩,8),(⟨5,15,true⟩,9),(⟨7,15,false⟩,10)],.dual ⟨#[-1,0,0,1,-1,0,1,0,0],0⟩,.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩,.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,4,5,1,5,3,0,3,0,0,3],.dual ⟨#[0,0,-1,0,-1,1,1,0,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,-1],0⟩]
private def rows : List (Job × Nat) := [((c10,(.cut 1)),0),((c10,(.cut 11)),1),((c10,(.cut 13)),2),((c10,(.cut 3)),3),((c10,(.cut 5)),4),((c10,(.cut 7)),5),((c10,(.cut 9)),6),((c10,.anchor),7),((c10,.half),11),((c3,(.cut 0)),12),((c8,(.cut 0)),13),((c24,(.cut 0)),14),((c61,(.cut 0)),15),((c73,(.cut 0)),16),((c91,(.cut 0)),17),((c104,(.cut 0)),13),((c116,(.cut 0)),13)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.L3To116
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.L3To116.rejects
