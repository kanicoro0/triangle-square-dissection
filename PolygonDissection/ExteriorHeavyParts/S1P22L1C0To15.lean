import PolygonDissection.ExteriorHeavyParts.S1P22L1Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C0To15
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨12880,1,56184⟩,⟨1156,1,5766⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c1 : List Block := [⟨9424,1,55032⟩,⟨4612,1,6918⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c2 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c3 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c4 : List Block := [⟨5184,1,7776⟩,⟨8852,1,54174⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c5 : List Block := [⟨5136,1,7704⟩,⟨8900,1,54246⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c6 : List Block := [⟨704,1,5088⟩,⟨13332,1,56862⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c7 : List Block := [⟨656,1,5016⟩,⟨13380,1,56934⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c8 : List Block := [⟨5184,1,7776⟩,⟨8196,2,49158⟩,⟨914,1,29211⟩,⟨18473,1,44157⟩]
def c9 : List Block := [⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨962,1,29283⟩,⟨18473,1,44157⟩]
def c10 : List Block := [⟨12880,1,56184⟩,⟨260,2,24966⟩,⟨1154,1,5763⟩,⟨18473,1,44157⟩]
def c11 : List Block := [⟨9424,1,55032⟩,⟨260,2,24966⟩,⟨4610,1,6915⟩,⟨18473,1,44157⟩]
def c12 : List Block := [⟨704,1,5088⟩,⟨8196,2,49158⟩,⟨5394,1,32667⟩,⟨18473,1,44157⟩]
def c13 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨5442,1,32739⟩,⟨18473,1,44157⟩]
def c14 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨260,2,24966⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c15 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def covers := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15]
private def nodes : Array Node := #[.palette #[0,1,2,3,4,0,4,2,1,4,2,3,4,4,0],.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.palette #[0,1,2,0,3,0,3,2,1,4,2,0,4,4,0],.pivot 11 [(⟨3,11,false⟩,0),(⟨4,11,true⟩,1),(⟨5,11,false⟩,2),(⟨6,11,true⟩,2),(⟨11,15,false⟩,3)],.palette #[0,1,2,3,4,0,4,4,1,2,4,3,2,4,0],.palette #[0,1,2,0,3,0,3,4,1,2,4,0,2,4,0],.pivot 10 [(⟨3,10,true⟩,5),(⟨4,10,false⟩,1),(⟨5,10,true⟩,2),(⟨6,10,false⟩,2),(⟨10,15,true⟩,6)],.palette #[0,1,2,0,3,0,4,5,1,5,4,0,4,2,0],.palette #[0,1,2,0,3,0,4,5,1,5,3,0,3,2,0],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[0,1,2,0,2,0,3,4,1,4,2,0,2,2,0],.palette #[0,1,2,0,3,0,2,4,1,4,2,0,2,2,0],.palette #[0,1,2,3,4,3,4,1,2,4,1,0,4,4,3],.palette #[0,1,2,0,3,0,3,1,2,4,1,0,4,4,0],.pivot 11 [(⟨3,11,false⟩,1),(⟨4,11,true⟩,1),(⟨5,11,false⟩,2),(⟨6,11,true⟩,14),(⟨11,15,false⟩,15)],.palette #[0,1,2,3,4,3,4,4,2,1,4,0,1,4,3],.palette #[0,1,2,0,3,0,3,4,2,1,4,0,1,4,0],.pivot 10 [(⟨3,10,true⟩,1),(⟨4,10,false⟩,1),(⟨5,10,true⟩,2),(⟨6,10,false⟩,17),(⟨10,15,true⟩,18)],.palette #[0,1,2,0,1,0,3,4,1,4,1,0,1,2,0],.palette #[0,1,2,0,3,0,1,4,1,4,1,0,1,2,0],.palette #[0,1,2,0,3,0,4,5,2,5,4,0,4,1,0],.palette #[0,1,2,0,3,0,4,5,2,5,3,0,3,1,0]]
private def rows : List (Job × Nat) := [((c0,(.cut 0)),4),((c1,(.cut 0)),7),((c2,(.cut 0)),8),((c3,(.cut 0)),9),((c4,(.cut 0)),10),((c5,(.cut 0)),11),((c6,(.cut 0)),12),((c7,(.cut 0)),13),((c8,(.cut 0)),10),((c9,(.cut 0)),11),((c10,(.cut 0)),16),((c11,(.cut 0)),19),((c12,(.cut 0)),20),((c13,(.cut 0)),21),((c14,(.cut 0)),22),((c15,(.cut 0)),23)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C0To15
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L1.C0To15.rejects
