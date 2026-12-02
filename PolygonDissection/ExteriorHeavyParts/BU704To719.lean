import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U704To719
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c704 : List Block := [⟨172384,2,110832⟩,⟨21512,1,16140⟩,⟨642,1,2499⟩,⟨67605,1,99903⟩]
def c705 : List Block := [⟨172096,2,110592⟩,⟨21800,1,16380⟩,⟨642,1,2499⟩,⟨67605,1,99903⟩]
def c706 : List Block := [⟨32768,2,20480⟩,⟨161128,1,122876⟩,⟨642,1,2499⟩,⟨67605,1,99903⟩]
def c707 : List Block := [⟨5184,1,28416⟩,⟨188712,2,123132⟩,⟨642,1,2499⟩,⟨67605,1,99903⟩]
def c708 : List Block := [⟨320,2,24768⟩,⟨193576,1,126780⟩,⟨642,1,2499⟩,⟨67605,1,99903⟩]
def c709 : List Block := [⟨32768,2,20480⟩,⟨155712,2,118784⟩,⟨5152,1,3888⟩,⟨906,1,2319⟩,⟨67605,1,99903⟩]
def c710 : List Block := [⟨188480,2,98304⟩,⟨5152,1,3888⟩,⟨906,1,2319⟩,⟨67605,1,99903⟩]
def c711 : List Block := [⟨172096,2,110592⟩,⟨21536,1,16176⟩,⟨906,1,2319⟩,⟨67605,1,99903⟩]
def c712 : List Block := [⟨32768,2,20480⟩,⟨160864,1,122672⟩,⟨906,1,2319⟩,⟨67605,1,99903⟩]
def c713 : List Block := [⟨5184,1,28416⟩,⟨188448,2,122928⟩,⟨906,1,2319⟩,⟨67605,1,99903⟩]
def c714 : List Block := [⟨188448,2,122928⟩,⟨5128,1,3852⟩,⟨962,1,26883⟩,⟨67605,1,99903⟩]
def c715 : List Block := [⟨172768,1,113136⟩,⟨16648,2,12492⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩]
def c716 : List Block := [⟨172384,2,110832⟩,⟨17032,1,14796⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩]
def c717 : List Block := [⟨172096,2,110592⟩,⟨17320,1,14652⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩]
def c718 : List Block := [⟨32768,2,20480⟩,⟨156648,1,121148⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩]
def c719 : List Block := [⟨704,1,27072⟩,⟨188712,2,123132⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩]
def covers := [c704,c705,c706,c707,c708,c709,c710,c711,c712,c713,c714,c715,c716,c717,c718,c719]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,3,3,4,5,4,2,0,2,3,6,3,0,3],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,3,5,3,6,3],.palette #[0,1,0,2,0,2,2,3,2,3,2,0,2,2,2,4,0,2],.palette #[0,1,0,2,0,2,3,4,5,4,6,7,6,2,2,2,0,2],.palette #[0,1,0,2,0,2,3,4,5,4,2,0,2,2,2,2,0,2],.palette #[0,1,0,1,0,2,3,4,4,4,2,0,2,3,3,5,6,3],.palette #[0,1,0,1,0,2,3,4,4,4,2,0,2,3,3,3,5,3],.palette #[0,1,0,1,0,2,3,4,4,4,2,0,2,3,5,3,6,3],.palette #[0,1,0,1,0,2,2,3,3,3,2,0,2,2,2,4,0,2],.palette #[0,1,0,1,0,2,3,4,4,4,5,6,5,2,2,2,0,2],.palette #[0,1,0,2,0,3,4,5,5,5,2,0,2,3,3,3,0,3],.dual ⟨#[-1,0,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,3,4,3,4,1,0,1,3,4,3,0,3],.palette #[0,1,0,2,0,2,3,4,4,4,1,0,1,3,5,3,6,3],.dual ⟨#[-1,0,0,0,-1,1,1,-1,0],0⟩]
private def rows : List (Job × Nat) := [((c704,(.cut 0)),0),((c705,(.cut 0)),1),((c706,(.cut 0)),2),((c707,(.cut 0)),3),((c708,(.cut 0)),4),((c709,(.cut 0)),5),((c710,(.cut 0)),6),((c711,(.cut 0)),7),((c712,(.cut 0)),8),((c713,(.cut 0)),9),((c714,(.cut 0)),10),((c715,(.cut 0)),11),((c716,(.cut 0)),12),((c717,(.cut 0)),13),((c718,(.cut 0)),14),((c719,(.cut 0)),11)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U704To719
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U704To719.rejects
