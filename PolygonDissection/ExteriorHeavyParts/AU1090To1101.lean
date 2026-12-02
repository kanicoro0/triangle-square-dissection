import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.U1090To1101
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c1090 : List Block := [⟨5184,1,28416⟩,⟨2080,2,1584⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨516117,1,24639⟩]
def c1091 : List Block := [⟨2112,2,26112⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨516117,1,24639⟩]
def c1092 : List Block := [⟨7264,1,26928⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨516117,1,24639⟩]
def c1093 : List Block := [⟨5184,1,28416⟩,⟨2728,1,4092⟩,⟨258,2,195⟩,⟨516117,1,24639⟩]
def c1094 : List Block := [⟨5152,1,3888⟩,⟨2760,1,28620⟩,⟨258,2,195⟩,⟨516117,1,24639⟩]
def c1095 : List Block := [⟨704,1,27072⟩,⟨7208,1,2364⟩,⟨258,2,195⟩,⟨516117,1,24639⟩]
def c1096 : List Block := [⟨5184,1,28416⟩,⟨2344,2,1788⟩,⟨642,1,2499⟩,⟨516117,1,24639⟩]
def c1097 : List Block := [⟨5152,1,3888⟩,⟨2376,2,26316⟩,⟨642,1,2499⟩,⟨516117,1,24639⟩]
def c1098 : List Block := [⟨2112,2,26112⟩,⟨5416,1,4092⟩,⟨642,1,2499⟩,⟨516117,1,24639⟩]
def c1099 : List Block := [⟨320,2,24768⟩,⟨7208,1,2364⟩,⟨642,1,2499⟩,⟨516117,1,24639⟩]
def c1100 : List Block := [⟨4672,1,28032⟩,⟨2344,2,1788⟩,⟨1154,1,2883⟩,⟨516117,1,24639⟩]
def c1101 : List Block := [⟨4640,1,3504⟩,⟨2376,2,26316⟩,⟨1154,1,2883⟩,⟨516117,1,24639⟩]
def covers := [c1090,c1091,c1092,c1093,c1094,c1095,c1096,c1097,c1098,c1099,c1100,c1101]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,3,4,5,6,5,7,8,7,9,10,9,9,9,9],.palette #[0,1,0,2,3,4,5,6,7,6,8,9,8,10,11,10,10,10,10],.palette #[0,1,0,2,0,3,3,4,5,4,6,6,6,0,7,0,0,0,0],.palette #[0,1,0,2,0,2,3,4,5,4,6,4,6,7,8,7,7,7,7],.palette #[0,1,0,2,0,3,2,4,5,4,6,4,6,0,7,0,0,0,0],.palette #[0,1,0,2,0,2,3,4,5,4,6,6,6,7,8,7,7,7,7],.palette #[0,1,0,2,0,2,3,4,5,4,6,7,6,8,9,8,8,8,8],.palette #[0,1,2,3,2,4,3,5,6,5,7,8,7,2,9,2,2,2,2],.palette #[0,1,0,2,0,2,3,4,5,4,5,6,5,7,8,7,7,7,7],.palette #[0,1,0,2,0,2,3,4,5,6,4,5,6,7,8,7,7,7,7],.palette #[0,1,2,3,2,4,3,5,6,7,5,6,7,2,8,2,2,2,2]]
private def rows : List (Job × Nat) := [((c1090,(.cut 0)),0),((c1091,(.cut 0)),1),((c1092,(.cut 0)),2),((c1093,(.cut 0)),3),((c1094,(.cut 0)),4),((c1095,(.cut 0)),5),((c1096,(.cut 0)),6),((c1097,(.cut 0)),7),((c1098,(.cut 0)),8),((c1099,(.cut 0)),5),((c1100,(.cut 0)),9),((c1101,(.cut 0)),10)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.U1090To1101
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.U1090To1101.rejects
