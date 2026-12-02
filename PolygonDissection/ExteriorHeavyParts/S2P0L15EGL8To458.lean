import PolygonDissection.ExteriorHeavyParts.S2P0L15Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGL8To458
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c8 : List Block := [⟨106528,2,208944⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨18773,1,210687⟩]
def c203 : List Block := [⟨98304,2,184320⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨26967,1,186108⟩]
def c331 : List Block := [⟨65536,2,163840⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨59735,1,165628⟩]
def c350 : List Block := [⟨49184,2,217136⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨76117,1,218879⟩]
def c446 : List Block := [⟨16416,2,196656⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨108885,1,198399⟩]
def c458 : List Block := [⟨8224,2,122928⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨117077,1,124671⟩]
def covers := [c8,c203,c331,c350,c446,c458]
private def nodes : Array Node := #[.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,-1],0⟩]
private def rows : List (Job × Nat) := [((c8,(.cut 0)),0),((c203,(.cut 0)),1),((c331,(.cut 0)),2),((c350,(.cut 0)),0),((c446,(.cut 0)),0),((c458,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGL8To458
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.EGL8To458.rejects
