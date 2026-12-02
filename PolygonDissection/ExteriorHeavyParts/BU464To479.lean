import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U464To479
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c464 : List Block := [⟨245760,2,221184⟩,⟨5184,1,28416⟩,⟨8872,1,199164⟩,⟨2327,1,1788⟩]
def c465 : List Block := [⟨32768,2,20480⟩,⟨218176,1,220928⟩,⟨8872,1,199164⟩,⟨2327,1,1788⟩]
def c466 : List Block := [⟨163840,2,184320⟩,⟨87072,1,114480⟩,⟨8904,1,223692⟩,⟨2327,1,1788⟩]
def c467 : List Block := [⟨245760,2,221184⟩,⟨4672,1,28032⟩,⟨9384,1,199548⟩,⟨2327,1,1788⟩]
def c468 : List Block := [⟨32768,2,20480⟩,⟨217664,1,220544⟩,⟨9384,1,199548⟩,⟨2327,1,1788⟩]
def c469 : List Block := [⟨163840,2,184320⟩,⟨86560,1,114096⟩,⟨9416,1,224076⟩,⟨2327,1,1788⟩]
def c470 : List Block := [⟨245760,2,221184⟩,⟨704,1,27072⟩,⟨13352,1,200508⟩,⟨2327,1,1788⟩]
def c471 : List Block := [⟨32768,2,20480⟩,⟨213696,1,219584⟩,⟨13352,1,200508⟩,⟨2327,1,1788⟩]
def c472 : List Block := [⟨163840,2,184320⟩,⟨82592,1,113136⟩,⟨13384,1,225036⟩,⟨2327,1,1788⟩]
def c473 : List Block := [⟨172096,2,110592⟩,⟨70688,1,102192⟩,⟨17032,1,14796⟩,⟨2327,1,1788⟩]
def c474 : List Block := [⟨131072,2,163840⟩,⟨111712,1,180016⟩,⟨17032,1,14796⟩,⟨2327,1,1788⟩]
def c475 : List Block := [⟨172096,2,110592⟩,⟨70176,1,101808⟩,⟨17544,1,15180⟩,⟨2327,1,1788⟩]
def c476 : List Block := [⟨131072,2,163840⟩,⟨111200,1,179632⟩,⟨17544,1,15180⟩,⟨2327,1,1788⟩]
def c477 : List Block := [⟨172096,2,110592⟩,⟨66208,1,100848⟩,⟨21512,1,16140⟩,⟨2327,1,1788⟩]
def c478 : List Block := [⟨131072,2,163840⟩,⟨107232,1,178672⟩,⟨21512,1,16140⟩,⟨2327,1,1788⟩]
def c479 : List Block := [⟨136256,1,192256⟩,⟨98976,1,121328⟩,⟨24584,2,208908⟩,⟨2327,1,1788⟩]
def covers := [c464,c465,c466,c467,c468,c469,c470,c471,c472,c473,c474,c475,c476,c477,c478,c479]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,1,2,1,0,1,3,4,3,5,6,6,6,6],.palette #[0,0,0,1,0,1,2,1,0,1,2,3,2,1,2,4,2,2],.dual ⟨#[0,-1,-1,1,0,1,0,0,0],0⟩,.palette #[0,0,0,1,0,1,2,1,0,3,1,0,3,4,5,5,5,5],.dual ⟨#[0,0,0,0,0,0,0,-1,-1],65536⟩,.palette #[0,0,0,1,0,1,2,3,4,3,1,0,1,5,6,6,6,6],.palette #[0,0,0,1,0,1,2,2,3,2,1,0,1,1,2,4,2,2],.palette #[0,0,0,1,0,2,3,1,0,1,2,0,2,3,4,3,5,3],.dual ⟨#[0,-1,-1,1,0,1,0,0,-1],0⟩,.palette #[0,0,0,1,0,2,3,1,0,2,1,0,2,3,4,3,5,3],.palette #[0,0,0,1,0,2,3,2,0,2,1,0,1,3,4,3,5,3],.palette #[0,0,0,1,0,2,3,2,0,2,3,4,3,5,5,2,2,3]]
private def rows : List (Job × Nat) := [((c464,(.cut 0)),0),((c465,(.cut 0)),1),((c466,(.cut 0)),2),((c467,(.cut 0)),3),((c468,(.cut 0)),4),((c469,(.cut 0)),2),((c470,(.cut 0)),5),((c471,(.cut 0)),6),((c472,(.cut 0)),2),((c473,(.cut 0)),7),((c474,(.cut 0)),8),((c475,(.cut 0)),9),((c476,(.cut 0)),8),((c477,(.cut 0)),10),((c478,(.cut 0)),8),((c479,(.cut 0)),11)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U464To479
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U464To479.rejects
