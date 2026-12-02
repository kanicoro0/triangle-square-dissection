import PolygonDissection.ExteriorHeavyParts.S2P2L14Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C80To89
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c80 : List Block := [⟨5184,1,28416⟩,⟨288,2,98544⟩,⟨648,1,2508⟩,⟨26647,1,124476⟩]
def c81 : List Block := [⟨320,2,123072⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨26647,1,124476⟩]
def c82 : List Block := [⟨704,1,27072⟩,⟨288,2,98544⟩,⟨5128,1,3852⟩,⟨26647,1,124476⟩]
def c83 : List Block := [⟨320,2,123072⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨26647,1,124476⟩]
def c84 : List Block := [⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,110787⟩,⟨26709,1,112191⟩]
def c85 : List Block := [⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨258,2,110787⟩,⟨26709,1,112191⟩]
def c86 : List Block := [⟨5152,1,3888⟩,⟨264,2,98508⟩,⟨642,1,14787⟩,⟨26709,1,112191⟩]
def c87 : List Block := [⟨288,2,98544⟩,⟨5128,1,3852⟩,⟨642,1,14787⟩,⟨26709,1,112191⟩]
def c88 : List Block := [⟨672,1,2544⟩,⟨264,2,98508⟩,⟨5122,1,16131⟩,⟨26709,1,112191⟩]
def c89 : List Block := [⟨288,2,98544⟩,⟨648,1,2508⟩,⟨5122,1,16131⟩,⟨26709,1,112191⟩]
def covers := [c80,c81,c82,c83,c84,c85,c86,c87,c88,c89]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,2,3,4,2,4,3,0,3,0,0],.palette #[0,0,0,1,0,2,3,4,3,4,2,0,2,0,0],.palette #[0,0,0,1,0,2,3,4,2,4,1,0,1,0,0],.palette #[0,0,0,1,0,2,3,4,3,4,1,0,1,0,0],.palette #[0,1,0,2,0,3,0,4,1,4,3,0,3,0,0],.palette #[0,1,0,2,0,3,0,4,1,4,2,0,2,0,0],.palette #[0,1,0,2,0,3,0,4,2,4,3,0,3,0,0],.palette #[0,1,0,2,0,3,0,4,3,4,2,0,2,0,0],.palette #[0,1,0,2,0,3,0,4,2,4,1,0,1,0,0],.palette #[0,1,0,2,0,3,0,4,3,4,1,0,1,0,0]]
private def rows : List (Job × Nat) := [((c80,(.cut 0)),0),((c81,(.cut 0)),1),((c82,(.cut 0)),2),((c83,(.cut 0)),3),((c84,(.cut 0)),4),((c85,(.cut 0)),5),((c86,(.cut 0)),6),((c87,(.cut 0)),7),((c88,(.cut 0)),8),((c89,(.cut 0)),9)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C80To89
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C80To89.rejects
