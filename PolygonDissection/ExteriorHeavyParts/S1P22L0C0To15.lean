import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C0To15
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨12880,1,56184⟩,⟨2052,2,44038⟩,⟨1154,1,5763⟩,⟨16681,1,25085⟩]
def c1 : List Block := [⟨12880,1,56184⟩,⟨1156,1,5766⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c2 : List Block := [⟨9424,1,55032⟩,⟨4612,1,6918⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c3 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c4 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c5 : List Block := [⟨5184,1,7776⟩,⟨8852,1,54174⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c6 : List Block := [⟨5136,1,7704⟩,⟨8900,1,54246⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c7 : List Block := [⟨704,1,5088⟩,⟨13332,1,56862⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c8 : List Block := [⟨656,1,5016⟩,⟨13380,1,56934⟩,⟨2050,2,44035⟩,⟨16681,1,25085⟩]
def c9 : List Block := [⟨5184,1,7776⟩,⟨8196,2,49158⟩,⟨2706,1,49051⟩,⟨16681,1,25085⟩]
def c10 : List Block := [⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨2754,1,49123⟩,⟨16681,1,25085⟩]
def c11 : List Block := [⟨9424,1,55032⟩,⟨2052,2,44038⟩,⟨4610,1,6915⟩,⟨16681,1,25085⟩]
def c12 : List Block := [⟨704,1,5088⟩,⟨8196,2,49158⟩,⟨7186,1,45595⟩,⟨16681,1,25085⟩]
def c13 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨7234,1,45667⟩,⟨16681,1,25085⟩]
def c14 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨2052,2,44038⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def c15 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨2052,2,44038⟩,⟨8194,2,49155⟩,⟨16681,1,25085⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15]
private def nodes : Array Node := #[.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 8 [(⟨3,8,false⟩,0),(⟨4,8,true⟩,0),(⟨5,8,false⟩,1),(⟨6,8,true⟩,1)],.pivot 7 [(⟨3,7,true⟩,0),(⟨4,7,false⟩,0),(⟨5,7,true⟩,1),(⟨6,7,false⟩,1)],.palette #[0,1,2,0,3,0,4,3,0,3,5,1,5,2,6],.palette #[0,1,2,0,3,0,4,4,0,4,5,1,5,2,6],.palette #[0,1,2,0,2,0,3,2,0,2,4,1,4,2,5],.palette #[0,1,2,0,3,0,2,2,0,2,4,1,4,2,5],.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.palette #[0,1,2,0,1,0,3,1,0,1,4,1,4,2,5],.palette #[0,1,2,0,3,0,1,1,0,1,4,1,4,2,5],.palette #[0,1,2,0,3,0,4,3,0,3,5,2,5,1,6],.palette #[0,1,2,0,3,0,4,4,0,4,5,2,5,1,6]]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),2),((c1,(.cut 0)),2),((c2,(.cut 0)),3),((c3,(.cut 0)),4),((c4,(.cut 0)),5),((c5,(.cut 0)),6),((c6,(.cut 0)),7),((c7,(.cut 0)),8),((c8,(.cut 0)),9),((c9,(.cut 0)),10),((c10,(.cut 0)),11),((c11,(.cut 0)),3),((c12,(.cut 0)),8),((c13,(.cut 0)),9),((c14,(.cut 0)),12),((c15,(.cut 0)),13)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C0To15
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C0To15.rejects
