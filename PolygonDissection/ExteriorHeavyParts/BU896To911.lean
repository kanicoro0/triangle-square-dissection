import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U896To911
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c896 : List Block := [⟨32768,2,20480⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨223575,1,22268⟩]
def c897 : List Block := [⟨32768,2,20480⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨223575,1,22268⟩]
def c898 : List Block := [⟨8256,2,221184⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c899 : List Block := [⟨5184,1,28416⟩,⟨8224,2,196656⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c900 : List Block := [⟨13408,1,225072⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c901 : List Block := [⟨704,1,27072⟩,⟨8224,2,196656⟩,⟨5128,1,3852⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c902 : List Block := [⟨8928,1,223728⟩,⟨5128,1,3852⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c903 : List Block := [⟨5184,1,28416⟩,⟨8872,1,199164⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c904 : List Block := [⟨704,1,27072⟩,⟨13352,1,200508⟩,⟨258,2,195⟩,⟨247829,1,222783⟩]
def c905 : List Block := [⟨320,2,24768⟩,⟨8224,2,196656⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
def c906 : List Block := [⟨8544,2,221424⟩,⟨5128,1,3852⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
def c907 : List Block := [⟨8256,2,221184⟩,⟨5416,1,4092⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
def c908 : List Block := [⟨8224,2,196656⟩,⟨5448,1,28620⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
def c909 : List Block := [⟨5184,1,28416⟩,⟨8488,2,196860⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
def c910 : List Block := [⟨320,2,24768⟩,⟨13352,1,200508⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
def c911 : List Block := [⟨8256,2,221184⟩,⟨5152,1,3888⟩,⟨906,1,2319⟩,⟨247829,1,222783⟩]
def covers := [c896,c897,c898,c899,c900,c901,c902,c903,c904,c905,c906,c907,c908,c909,c910,c911]
private def nodes : Array Node := #[.dual ⟨#[0,-1,-1,1,-1,1,1,-1,0],0⟩,.palette #[0,1,0,2,0,3,4,5,6,5,3,0,3,4,7,7,7,7],.palette #[0,1,0,2,0,3,4,5,6,5,4,0,4,3,0,0,0,0],.palette #[0,1,0,2,0,3,3,4,5,4,3,0,3,3,0,0,0,0],.palette #[0,1,0,2,0,3,4,5,6,5,2,0,2,3,0,0,0,0],.palette #[0,1,0,2,0,3,3,4,5,4,2,0,2,3,0,0,0,0],.palette #[0,1,0,2,0,2,3,4,5,4,3,0,3,2,0,0,0,0],.palette #[0,1,0,2,0,2,3,4,5,4,2,0,2,2,0,0,0,0],.palette #[0,1,0,2,0,2,3,4,2,4,2,0,2,3,5,5,5,5],.palette #[0,1,0,2,0,3,2,4,2,4,2,0,2,3,0,0,0,0],.palette #[0,1,0,1,0,2,3,4,4,4,2,0,2,3,5,5,5,5]]
private def rows : List (Job × Nat) := [((c896,(.cut 0)),0),((c897,(.cut 0)),0),((c898,(.cut 0)),1),((c899,(.cut 0)),2),((c900,(.cut 0)),3),((c901,(.cut 0)),4),((c902,(.cut 0)),5),((c903,(.cut 0)),6),((c904,(.cut 0)),7),((c905,(.cut 0)),4),((c906,(.cut 0)),5),((c907,(.cut 0)),8),((c908,(.cut 0)),9),((c909,(.cut 0)),6),((c910,(.cut 0)),7),((c911,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U896To911
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U896To911.rejects
