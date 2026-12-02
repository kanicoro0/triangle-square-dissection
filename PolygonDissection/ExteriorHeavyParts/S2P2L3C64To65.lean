import PolygonDissection.ExteriorHeavyParts.S2P2L3Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L3.C64To65
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c64 : List Block := [⟨16384,2,163840⟩,⟨1184,1,2928⟩,⟨4610,1,15747⟩,⟨10589,1,177907⟩]
def c65 : List Block := [⟨16384,2,163840⟩,⟨672,1,2544⟩,⟨5122,1,16131⟩,⟨10589,1,177907⟩]
def covers := [c64,c65]
private def nodes : Array Node := #[.dual ⟨#[-1,0,-1,1,-1,1,1,-1,-1],0⟩]
private def rows : List (Job × Nat) := [((c64,(.cut 0)),0),((c65,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L3.C64To65
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L3.C64To65.rejects
