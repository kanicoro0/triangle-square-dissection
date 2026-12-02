import PolygonDissection.ExteriorHeavyParts.S2P0L18Data
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorOddBan
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGL98To278
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c98 : List Block := [⟨73760,2,188464⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨51541,1,190207⟩]
def c211 : List Block := [⟨65536,2,163840⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨59735,1,165628⟩]
def c253 : List Block := [⟨32768,2,118784⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨92503,1,120572⟩]
def c266 : List Block := [⟨16416,2,196656⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨108885,1,198399⟩]
def c278 : List Block := [⟨8224,2,24624⟩,⟨4616,1,3468⟩,⟨1154,1,2883⟩,⟨117077,1,26367⟩]
def covers := [c98,c211,c253,c266,c278]
private def nodes : Array Node := #[.dual ⟨#[-1,-1,0,1,-1,1,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,0,0],0⟩]
private def rows : List (Job × Nat) := [((c98,(.cut 0)),0),((c211,(.cut 0)),1),((c253,(.cut 0)),2),((c266,(.cut 0)),0),((c278,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_even checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGL98To278
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.EGL98To278.rejects
