import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.L153To201
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c153 : List Block := [⟨5152,1,3888⟩,⟨33736,1,211212⟩,⟨2050,2,13827⟩,⟨24597,1,196671⟩]
def c156 : List Block := [⟨672,1,2544⟩,⟨38216,1,212940⟩,⟨2050,2,13827⟩,⟨24597,1,196671⟩]
def c160 : List Block := [⟨2080,2,1584⟩,⟨33736,1,211212⟩,⟨5122,1,16131⟩,⟨24597,1,196671⟩]
def c162 : List Block := [⟨5184,1,28416⟩,⟨2080,2,1584⟩,⟨33674,1,223503⟩,⟨24597,1,196671⟩]
def c163 : List Block := [⟨2112,2,26112⟩,⟨5152,1,3888⟩,⟨33674,1,223503⟩,⟨24597,1,196671⟩]
def c178 : List Block := [⟨2112,2,26112⟩,⟨672,1,2544⟩,⟨38154,1,225231⟩,⟨24597,1,196671⟩]
def c179 : List Block := [⟨704,1,27072⟩,⟨2080,2,1584⟩,⟨38154,1,225231⟩,⟨24597,1,196671⟩]
def c200 : List Block := [⟨5152,1,3888⟩,⟨33416,1,186828⟩,⟨258,2,110787⟩,⟨26709,1,222783⟩]
def c201 : List Block := [⟨672,1,2544⟩,⟨37896,1,188172⟩,⟨258,2,110787⟩,⟨26709,1,222783⟩]
def covers := [c153,c156,c160,c162,c163,c178,c179,c200,c201]
private def nodes : Array Node := #[.palette #[0,1,0,1,0,2,3,1,1,1,3,4,3,5,6,1],.palette #[0,1,0,1,0,2,3,1,1,1,4,5,4,0,6,1],.palette #[0,1,0,1,0,2,3,1,1,1,4,5,4,6,7,1],.palette #[0,1,0,1,0,2,3,4,4,4,5,6,5,7,8,4],.palette #[0,1,0,1,0,2,3,1,1,1,3,4,3,5,6,7],.dual ⟨#[0,0,0,0,0,0,0,0,0],4288⟩,.palette #[0,1,2,1,0,3,4,1,1,1,4,5,4,2,6,1],.dual ⟨#[-1,-1,0,1,1,0,1,1,-1],0⟩,.pivot 0 [(⟨0,3,true⟩,6),(⟨0,16,false⟩,7),(⟨0,17,true⟩,7)],.dual ⟨#[0,0,0,0,0,0,0,0,0],16⟩,.palette #[0,1,0,1,0,2,3,3,1,3,1,4,1,5,6,1],.palette #[0,1,0,1,0,2,3,4,1,4,1,5,1,0,6,1],.palette #[0,1,0,1,0,2,3,4,1,4,1,5,1,6,7,1],.palette #[0,1,0,1,0,2,3,4,5,4,5,6,5,7,8,9],.palette #[0,1,0,1,0,2,3,3,1,3,1,4,1,5,6,7],.dual ⟨#[0,0,0,0,0,0,0,0,0],4096⟩,.palette #[0,1,2,1,0,3,4,4,1,4,1,5,1,2,6,1],.pivot 0 [(⟨0,3,true⟩,16),(⟨0,16,false⟩,7),(⟨0,17,true⟩,7)],.palette #[0,1,0,2,0,3,2,2,2,2,4,5,4,0,6,2],.palette #[0,1,0,2,0,3,2,4,2,4,2,1,2,0,5,2],.dual ⟨#[0,0,0,0,0,0,0,0,0],1⟩,.palette #[0,1,0,1,0,2,3,4,1,4,1,3,1,0,5,1],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,0,4,1,4,2,0,2,0,5,2]]
private def rows : List (Job × Nat) := [((c162,(.cut 1)),0),((c162,(.cut 11)),1),((c162,(.cut 13)),1),((c162,(.cut 3)),2),((c162,(.cut 5)),3),((c162,(.cut 7)),4),((c162,(.cut 9)),5),((c162,.anchor),8),((c162,.half),9),((c179,(.cut 1)),10),((c179,(.cut 11)),11),((c179,(.cut 13)),11),((c179,(.cut 3)),12),((c179,(.cut 5)),13),((c179,(.cut 7)),14),((c179,(.cut 9)),15),((c179,.anchor),17),((c179,.half),9),((c153,(.cut 0)),18),((c156,(.cut 0)),19),((c160,(.cut 0)),20),((c163,(.cut 0)),1),((c178,(.cut 0)),21),((c200,(.cut 0)),22),((c201,(.cut 0)),23)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.L153To201
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.L153To201.rejects
