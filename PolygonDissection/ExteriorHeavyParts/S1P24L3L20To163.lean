import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.L20To163
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c20 : List Block := [⟨5184,1,7776⟩,⟨17028,1,45958⟩,⟨8466,2,49563⟩,⟨2089,1,27773⟩]
def c21 : List Block := [⟨704,1,5088⟩,⟨21508,1,48646⟩,⟨8466,2,49563⟩,⟨2089,1,27773⟩]
def c24 : List Block := [⟨5136,1,7704⟩,⟨17028,1,45958⟩,⟨8514,2,49635⟩,⟨2089,1,27773⟩]
def c25 : List Block := [⟨656,1,5016⟩,⟨21508,1,48646⟩,⟨8514,2,49635⟩,⟨2089,1,27773⟩]
def c31 : List Block := [⟨320,2,480⟩,⟨17028,1,45958⟩,⟨13330,1,56859⟩,⟨2089,1,27773⟩]
def c32 : List Block := [⟨656,1,5016⟩,⟨16644,2,41350⟩,⟨13378,1,56931⟩,⟨2089,1,27773⟩]
def c33 : List Block := [⟨272,2,408⟩,⟨17028,1,45958⟩,⟨13378,1,56931⟩,⟨2089,1,27773⟩]
def c83 : List Block := [⟨21568,1,48736⟩,⟨656,1,5016⟩,⟨260,2,390⟩,⟨10283,1,44158⟩]
def c98 : List Block := [⟨17088,1,46048⟩,⟨272,2,408⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
def c100 : List Block := [⟨16704,2,41440⟩,⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
def c102 : List Block := [⟨704,1,5088⟩,⟨16656,2,41368⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
def c103 : List Block := [⟨320,2,480⟩,⟨17040,1,45976⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
def c110 : List Block := [⟨704,1,5088⟩,⟨272,2,408⟩,⟨21508,1,48646⟩,⟨10283,1,44158⟩]
def c111 : List Block := [⟨320,2,480⟩,⟨656,1,5016⟩,⟨21508,1,48646⟩,⟨10283,1,44158⟩]
def c162 : List Block := [⟨8256,2,49248⟩,⟨5136,1,7704⟩,⟨644,1,4998⟩,⟨18731,1,52734⟩]
def c163 : List Block := [⟨5184,1,7776⟩,⟨8208,2,49176⟩,⟨644,1,4998⟩,⟨18731,1,52734⟩]
def covers := [c20,c21,c24,c25,c31,c32,c33,c83,c98,c100,c102,c103,c110,c111,c162,c163]
private def nodes : Array Node := #[.dual ⟨#[0,0,-1,0,-1,1,1,0],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,2,0,2,1,2],.dual ⟨#[0,-1,0,0,-1,1,1,0],0⟩,.palette #[0,1,2,0,3,0,1,4,5,4,2,0,2,1,2],.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.palette #[0,1,2,0,1,0,3,4,5,4,1,0,1,1,2],.pivot 1 [(⟨1,9,true⟩,4),(⟨1,12,false⟩,4),(⟨1,15,true⟩,5)],.palette #[0,1,2,0,3,0,1,4,5,4,1,0,1,1,2],.dual ⟨#[1,0,-1,0,-1,1,-1,-1],0⟩,.pivot 1 [(⟨1,9,true⟩,8),(⟨1,12,false⟩,8),(⟨1,15,true⟩,7)],.palette #[0,0,1,0,2,0,3,4,5,4,3,0,3,0,3],.palette #[0,0,1,0,2,0,3,4,5,4,1,0,1,0,3],.palette #[0,0,1,0,2,0,3,4,5,4,1,0,1,0,2],.palette #[0,0,1,0,2,0,3,4,5,4,1,0,1,0,1]]
private def rows : List (Job × Nat) := [((c20,(.cut 0)),0),((c21,(.cut 0)),1),((c24,(.cut 0)),2),((c25,(.cut 0)),3),((c31,(.cut 0)),6),((c32,(.cut 0)),7),((c33,(.cut 0)),9),((c83,(.cut 0)),10),((c98,(.cut 0)),11),((c100,(.cut 0)),11),((c102,(.cut 0)),12),((c103,(.cut 0)),12),((c110,(.cut 0)),13),((c111,(.cut 0)),13),((c162,(.cut 0)),2),((c163,(.cut 0)),0)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.L20To163
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.L20To163.rejects
