import PolygonDissection.ExteriorHeavyParts.S2P2L1Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGL3To97
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c3 : List Block := [⟨17088,1,190912⟩,⟨13352,1,220988⟩,⟨258,2,110787⟩,⟨2069,1,1599⟩]
def c24 : List Block := [⟨17088,1,190912⟩,⟨8200,2,217100⟩,⟨5410,1,114675⟩,⟨2069,1,1599⟩]
def c77 : List Block := [⟨704,1,27072⟩,⟨8224,2,196656⟩,⟨21770,1,225231⟩,⟨2069,1,1599⟩]
def c93 : List Block := [⟨21056,1,191872⟩,⟨1184,1,2928⟩,⟨8200,2,217100⟩,⟨2327,1,112380⟩]
def c97 : List Block := [⟨8256,2,221184⟩,⟨4640,1,3504⟩,⟨17544,1,187212⟩,⟨2327,1,112380⟩]
def covers := [c3,c24,c77,c93,c97]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,2,3,3,1,3,2,4,2,2,3],.palette #[0,1,0,2,0,2,3,4,1,4,5,6,5,2,3],.palette #[0,1,0,2,0,2,3,4,1,4,2,0,2,2,3],.palette #[0,1,0,2,3,2,4,4,1,4,2,3,2,2,4],.dual ⟨#[0,-1,-1,0,0,1,0,0,0],0⟩,.pivot 2 [(⟨2,5,true⟩,3),(⟨2,9,true⟩,4),(⟨2,10,false⟩,4)],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[0,1,0,2,0,1,3,3,1,3,1,4,1,2,3],.palette #[0,1,0,2,0,1,3,4,1,4,1,5,1,2,3],.palette #[0,1,0,2,0,1,3,4,1,4,1,0,1,2,3],.palette #[0,1,2,3,2,1,4,4,1,4,1,0,1,3,4],.dual ⟨#[-1,0,-1,-1,1,1,1,-1,-1],0⟩,.pivot 1 [(⟨1,4,true⟩,10),(⟨1,9,false⟩,11),(⟨1,10,true⟩,11)],.dual ⟨#[0,0,0,0,0,0,0,0,0],4⟩,.palette #[0,1,0,1,0,2,3,3,1,3,1,4,1,5,1],.palette #[0,1,0,1,0,2,3,4,1,4,1,5,1,6,1],.palette #[0,1,0,1,0,2,3,4,1,4,1,0,1,5,1],.palette #[0,1,2,1,0,3,4,4,1,4,1,2,1,5,1],.dual ⟨#[-1,-1,0,0,0,1,0,0,0],0⟩,.pivot 0 [(⟨0,3,true⟩,17),(⟨0,9,true⟩,18),(⟨0,10,false⟩,18)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[0,0,0,1,0,2,3,4,0,3,4,0,3,1,3],.palette #[0,0,0,1,0,2,3,4,0,5,4,0,5,1,3],.palette #[0,0,0,1,0,2,3,2,0,4,2,0,4,1,3],.dual ⟨#[0,-1,-1,1,-1,1,1,1,-1],0⟩,.pivot 7 [(⟨7,10,false⟩,23),(⟨7,13,true⟩,24)],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,1],0⟩]
private def rows : List (Job × Nat) := [((c3,(.cut 1)),0),((c3,(.cut 13)),1),((c3,(.cut 3)),2),((c3,.anchor),5),((c3,.half),6),((c24,(.cut 1)),7),((c24,(.cut 13)),8),((c24,(.cut 3)),9),((c24,.anchor),12),((c24,.half),13),((c77,(.cut 1)),14),((c77,(.cut 13)),15),((c77,(.cut 3)),16),((c77,.anchor),19),((c77,.half),20),((c93,(.cut 1)),21),((c93,(.cut 13)),22),((c93,(.cut 3)),23),((c93,.anchor),6),((c93,.half),25),((c97,(.cut 0)),26)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGL3To97
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.EGL3To97.rejects
