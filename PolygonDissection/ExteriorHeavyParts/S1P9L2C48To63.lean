import PolygonDissection.ExteriorHeavyParts.S1P9L2Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C48To63
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c48 : List Block := [⟨9248,1,6960⟩,⟨18568,1,46668⟩,⟨258,2,24771⟩,⟨4693,1,52671⟩]
def c49 : List Block := [⟨16672,2,41200⟩,⟨10248,1,7692⟩,⟨1154,1,29507⟩,⟨4693,1,52671⟩]
def c50 : List Block := [⟨10272,1,7728⟩,⟨16648,2,41164⟩,⟨1154,1,29507⟩,⟨4693,1,52671⟩]
def c51 : List Block := [⟨16672,2,41200⟩,⟨9224,1,6924⟩,⟨2178,1,30275⟩,⟨4693,1,52671⟩]
def c52 : List Block := [⟨9248,1,6960⟩,⟨16648,2,41164⟩,⟨2178,1,30275⟩,⟨4693,1,52671⟩]
def c53 : List Block := [⟨16384,2,40960⟩,⟨10272,1,7728⟩,⟨1160,1,4940⟩,⟨4951,1,44412⟩]
def c54 : List Block := [⟨16384,2,40960⟩,⟨9248,1,6960⟩,⟨2184,1,5708⟩,⟨4951,1,44412⟩]
def c55 : List Block := [⟨16384,2,40960⟩,⟨2208,1,5744⟩,⟨9224,1,6924⟩,⟨4951,1,44412⟩]
def c56 : List Block := [⟨16384,2,40960⟩,⟨1184,1,4976⟩,⟨10248,1,7692⟩,⟨4951,1,44412⟩]
def c57 : List Block := [⟨1216,1,54080⟩,⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨258,2,24771⟩,⟨16917,1,41407⟩]
def c58 : List Block := [⟨10272,1,7728⟩,⟨5320,1,57164⟩,⟨258,2,24771⟩,⟨16917,1,41407⟩]
def c59 : List Block := [⟨1216,1,54080⟩,⟨4128,2,3120⟩,⟨10248,1,7692⟩,⟨258,2,24771⟩,⟨16917,1,41407⟩]
def c60 : List Block := [⟨5344,1,57200⟩,⟨10248,1,7692⟩,⟨258,2,24771⟩,⟨16917,1,41407⟩]
def c61 : List Block := [⟨1216,1,54080⟩,⟨14376,1,4668⟩,⟨258,2,24771⟩,⟨16917,1,41407⟩]
def c62 : List Block := [⟨320,2,49344⟩,⟨10272,1,7728⟩,⟨4104,2,3084⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def c63 : List Block := [⟨10592,1,57072⟩,⟨4104,2,3084⟩,⟨1154,1,29507⟩,⟨16917,1,41407⟩]
def covers := [c48,c49,c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,c60,c61,c62,c63]
private def nodes : Array Node := #[.palette #[0,1,0,2,3,4,5,6,1,5,7,6,5,7,6],.palette #[0,1,0,2,0,3,4,2,1,0,3,2,0,3,5],.palette #[0,1,0,2,0,3,0,4,5,6,7,4,6,7,2],.dual ⟨#[0,0,0,0,0,0,0,0],512⟩,.dual ⟨#[-1,-1,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,2,3,0,4,5,1,6,5,7,1,5,7,6],.palette #[0,1,0,2,0,3,4,1,3,0,2,1,0,2,5],.palette #[0,1,2,3,0,4,0,5,6,7,8,5,7,8,4],.palette #[0,1,2,3,2,4,5,1,6,5,7,1,5,7,6],.palette #[0,1,0,2,0,3,4,1,2,0,3,1,0,3,5],.palette #[0,1,2,3,2,4,2,5,6,7,8,5,7,8,3],.dual ⟨#[-1,-1,0,1,-1,1,1,-1],0⟩,.dual ⟨#[-1,0,-1,1,-1,1,1,-1],0⟩,.dual ⟨#[0,-1,-1,1,-1,1,1,-1],0⟩,.palette #[0,1,0,2,0,3,4,4,1,0,4,5,6,5,0],.palette #[0,1,0,2,0,3,2,2,1,0,2,4,2,4,0],.palette #[0,1,0,2,0,3,3,3,1,0,3,4,3,4,0],.palette #[0,1,0,2,0,2,3,3,1,0,3,4,4,4,0],.palette #[0,1,0,2,0,3,4,1,4,0,1,5,6,5,0],.dual ⟨#[-1,0,-1,1,-1,0,1,-1],0⟩]
private def rows : List (Job × Nat) := [((c48,(.cut 1)),0),((c48,(.cut 3)),1),((c48,(.cut 5)),2),((c48,.anchor),3),((c48,.half),4),((c51,(.cut 1)),5),((c51,(.cut 3)),6),((c51,(.cut 5)),7),((c51,.anchor),3),((c51,.half),4),((c52,(.cut 1)),8),((c52,(.cut 3)),9),((c52,(.cut 5)),10),((c52,.anchor),3),((c52,.half),4),((c49,(.cut 0)),11),((c50,(.cut 0)),12),((c53,(.cut 0)),13),((c54,(.cut 0)),13),((c55,(.cut 0)),13),((c56,(.cut 0)),13),((c57,(.cut 0)),14),((c58,(.cut 0)),15),((c59,(.cut 0)),14),((c60,(.cut 0)),16),((c61,(.cut 0)),17),((c62,(.cut 0)),18),((c63,(.cut 0)),19)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C48To63
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L2.C48To63.rejects
