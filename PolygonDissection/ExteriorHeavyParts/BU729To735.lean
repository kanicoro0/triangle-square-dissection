import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U729To735
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c729 : List Block := [⟨32768,2,20480⟩,⟨135712,1,167344⟩,⟨26058,1,220047⟩,⟨67605,1,99903⟩]
def c730 : List Block := [⟨32768,2,20480⟩,⟨135592,1,165052⟩,⟨26178,1,217731⟩,⟨67605,1,99903⟩]
def c731 : List Block := [⟨32768,2,20480⟩,⟨155712,2,118784⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨67863,1,100092⟩]
def c732 : List Block := [⟨188480,2,98304⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨67863,1,100092⟩]
def c733 : List Block := [⟨172096,2,110592⟩,⟨21536,1,16176⟩,⟨648,1,2508⟩,⟨67863,1,100092⟩]
def c734 : List Block := [⟨32768,2,20480⟩,⟨160864,1,122672⟩,⟨648,1,2508⟩,⟨67863,1,100092⟩]
def c735 : List Block := [⟨5184,1,28416⟩,⟨188448,2,122928⟩,⟨648,1,2508⟩,⟨67863,1,100092⟩]
def covers := [c729,c730,c731,c732,c733,c734,c735]
private def nodes : Array Node := #[.dual ⟨#[0,0,0,0,0,0,0,-1,0],64⟩,.dual ⟨#[0,0,0,0,-1,0,0,-1,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,1,2,0,2,3,3,4,5,3],.palette #[0,0,0,1,0,2,3,1,0,1,2,0,2,3,3,3,4,3],.palette #[0,0,0,1,0,2,3,1,0,1,2,0,2,3,4,3,5,3],.dual ⟨#[0,-1,0,1,-1,0,1,-1,0],0⟩,.palette #[0,0,0,1,0,2,3,1,0,1,4,5,4,2,2,2,0,2]]
private def rows : List (Job × Nat) := [((c729,(.cut 0)),0),((c730,(.cut 0)),1),((c731,(.cut 0)),2),((c732,(.cut 0)),3),((c733,(.cut 0)),4),((c734,(.cut 0)),5),((c735,(.cut 0)),6)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U729To735
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U729To735.rejects
