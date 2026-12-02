import PolygonDissection.ExteriorHeavyParts.S1P22L0Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C32To47
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c32 : List Block := [⟨704,1,5088⟩,⟨13332,1,56862⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c33 : List Block := [⟨656,1,5016⟩,⟨13380,1,56934⟩,⟨258,2,24963⟩,⟨18473,1,44157⟩]
def c34 : List Block := [⟨5184,1,7776⟩,⟨8196,2,49158⟩,⟨914,1,29211⟩,⟨18473,1,44157⟩]
def c35 : List Block := [⟨5136,1,7704⟩,⟨8196,2,49158⟩,⟨962,1,29283⟩,⟨18473,1,44157⟩]
def c36 : List Block := [⟨12880,1,56184⟩,⟨260,2,24966⟩,⟨1154,1,5763⟩,⟨18473,1,44157⟩]
def c37 : List Block := [⟨9424,1,55032⟩,⟨260,2,24966⟩,⟨4610,1,6915⟩,⟨18473,1,44157⟩]
def c38 : List Block := [⟨704,1,5088⟩,⟨8196,2,49158⟩,⟨5394,1,32667⟩,⟨18473,1,44157⟩]
def c39 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨5442,1,32739⟩,⟨18473,1,44157⟩]
def c40 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨260,2,24966⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c41 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨260,2,24966⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c42 : List Block := [⟨5184,1,7776⟩,⟨916,1,29214⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c43 : List Block := [⟨5136,1,7704⟩,⟨964,1,29286⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c44 : List Block := [⟨704,1,5088⟩,⟨5396,1,32670⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c45 : List Block := [⟨656,1,5016⟩,⟨5444,1,32742⟩,⟨8194,2,49155⟩,⟨18473,1,44157⟩]
def c46 : List Block := [⟨5184,1,7776⟩,⟨656,1,5016⟩,⟨8454,2,41349⟩,⟨18473,1,44157⟩]
def c47 : List Block := [⟨704,1,5088⟩,⟨5136,1,7704⟩,⟨8454,2,41349⟩,⟨18473,1,44157⟩]
def covers := [c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46,c47]
private def nodes : Array Node := #[.palette #[0,1,2,0,2,0,3,4,1,4,2,0,2,2,5],.palette #[0,1,2,0,3,0,2,4,1,4,2,0,2,2,5],.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.dual ⟨#[1,1,-1,-1,-1,-1,1,-1],0⟩,.dual ⟨#[1,-1,1,-1,-1,-1,1,-1],0⟩,.pivot 11 [(⟨3,11,false⟩,4),(⟨4,11,true⟩,4),(⟨5,11,false⟩,5),(⟨6,11,true⟩,5)],.pivot 10 [(⟨3,10,true⟩,4),(⟨4,10,false⟩,4),(⟨5,10,true⟩,5),(⟨6,10,false⟩,5)],.palette #[0,1,2,0,1,0,3,4,1,4,1,0,1,2,5],.palette #[0,1,2,0,3,0,1,4,1,4,1,0,1,2,5],.palette #[0,1,2,0,3,0,4,5,2,5,4,0,4,1,6],.palette #[0,1,2,0,3,0,4,5,2,5,3,0,3,1,6],.palette #[0,1,2,0,2,0,3,4,2,4,2,0,2,1,5],.palette #[0,1,2,0,3,0,2,4,2,4,2,0,2,1,5],.palette #[0,1,1,0,2,0,3,4,1,4,3,0,3,1,5],.palette #[0,1,1,0,2,0,3,4,1,4,2,0,2,1,5]]
private def rows : List (Job × Nat) := [((c32,(.cut 0)),0),((c33,(.cut 0)),1),((c34,(.cut 0)),2),((c35,(.cut 0)),3),((c36,(.cut 0)),6),((c37,(.cut 0)),7),((c38,(.cut 0)),8),((c39,(.cut 0)),9),((c40,(.cut 0)),10),((c41,(.cut 0)),11),((c42,(.cut 0)),2),((c43,(.cut 0)),3),((c44,(.cut 0)),12),((c45,(.cut 0)),13),((c46,(.cut 0)),14),((c47,(.cut 0)),15)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C32To47
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L0.C32To47.rejects
