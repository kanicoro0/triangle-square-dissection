import PolygonDissection.ExteriorHeavyParts.S1P13L12Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C0To7
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨106656,1,51312⟩,⟨16392,2,49164⟩,⟨2562,1,1923⟩,⟨5461,1,4095⟩]
def c1 : List Block := [⟨65536,2,40960⟩,⟨57512,1,43132⟩,⟨2562,1,1923⟩,⟨5461,1,4095⟩]
def c2 : List Block := [⟨32768,2,24576⟩,⟨90280,1,26748⟩,⟨2562,1,1923⟩,⟨5461,1,4095⟩]
def c3 : List Block := [⟨16416,2,49200⟩,⟨106632,1,51276⟩,⟨2562,1,1923⟩,⟨5461,1,4095⟩]
def c4 : List Block := [⟨106656,1,51312⟩,⟨2568,1,1932⟩,⟨16386,2,49155⟩,⟨5461,1,4095⟩]
def c5 : List Block := [⟨2592,1,1968⟩,⟨106632,1,51276⟩,⟨16386,2,49155⟩,⟨5461,1,4095⟩]
def c6 : List Block := [⟨65536,2,40960⟩,⟨2592,1,1968⟩,⟨57482,1,43087⟩,⟨5461,1,4095⟩]
def c7 : List Block := [⟨65536,2,40960⟩,⟨2568,1,1932⟩,⟨57506,1,43123⟩,⟨5461,1,4095⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7]
private def nodes : Array Node := #[.dual ⟨#[-1,0,-1,1,1,1,0,0],0⟩,.dual ⟨#[0,0,0,0,0,0,-1,-1],0⟩,.dual ⟨#[-1,-1,0,1,1,1,0,0],0⟩,.dual ⟨#[0,-1,-1,1,1,1,0,0],0⟩]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),0),((c1,(.cut 0)),1),((c2,(.cut 0)),1),((c3,(.cut 0)),2),((c4,(.cut 0)),3),((c5,(.cut 0)),3),((c6,(.cut 0)),1),((c7,(.cut 0)),1)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C0To7
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P13L12.C0To7.rejects
