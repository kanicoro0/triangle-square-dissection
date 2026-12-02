import PolygonDissection.ExteriorHeavyParts.S2P2L14Data
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C16To31
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c16 : List Block := [⟨16384,2,20480⟩,⟨672,1,2544⟩,⟨13642,1,188367⟩,⟨2069,1,165439⟩]
def c17 : List Block := [⟨16384,2,20480⟩,⟨648,1,2508⟩,⟨13666,1,188403⟩,⟨2069,1,165439⟩]
def c18 : List Block := [⟨5184,1,28416⟩,⟨672,1,2544⟩,⟨24842,2,188623⟩,⟨2069,1,165439⟩]
def c19 : List Block := [⟨704,1,27072⟩,⟨5152,1,3888⟩,⟨24842,2,188623⟩,⟨2069,1,165439⟩]
def c20 : List Block := [⟨5184,1,28416⟩,⟨648,1,2508⟩,⟨24866,2,188659⟩,⟨2069,1,165439⟩]
def c21 : List Block := [⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨24866,2,188659⟩,⟨2069,1,165439⟩]
def c22 : List Block := [⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨24898,2,164035⟩,⟨2069,1,165439⟩]
def c23 : List Block := [⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨24898,2,164035⟩,⟨2069,1,165439⟩]
def c24 : List Block := [⟨16384,2,20480⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨10583,1,22268⟩]
def c25 : List Block := [⟨16384,2,20480⟩,⟨4640,1,3504⟩,⟨1160,1,2892⟩,⟨10583,1,22268⟩]
def c26 : List Block := [⟨16384,2,20480⟩,⟨1184,1,2928⟩,⟨4616,1,3468⟩,⟨10583,1,22268⟩]
def c27 : List Block := [⟨16384,2,20480⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨10583,1,22268⟩]
def c28 : List Block := [⟨8256,2,221184⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,110787⟩,⟨18453,1,185919⟩]
def c29 : List Block := [⟨13408,1,225072⟩,⟨648,1,2508⟩,⟨258,2,110787⟩,⟨18453,1,185919⟩]
def c30 : List Block := [⟨8256,2,221184⟩,⟨672,1,2544⟩,⟨5128,1,3852⟩,⟨258,2,110787⟩,⟨18453,1,185919⟩]
def c31 : List Block := [⟨8928,1,223728⟩,⟨5128,1,3852⟩,⟨258,2,110787⟩,⟨18453,1,185919⟩]
def covers := [c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
private def nodes : Array Node := #[.palette #[0,1,0,1,0,2,1,3,1,3,1,0,1,1,4],.palette #[0,1,0,2,0,1,1,3,1,3,1,0,1,1,4],.palette #[0,1,0,1,0,2,3,4,1,4,5,0,5,1,1],.dual ⟨#[0,0,-1,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,1,3,4,1,4,5,0,5,1,1],.dual ⟨#[0,-1,0,0,-1,1,1,0,0],0⟩,.palette #[0,1,0,2,0,3,1,4,1,4,3,0,3,1,1],.palette #[0,1,0,2,0,3,1,4,1,4,2,0,2,1,1],.dual ⟨#[0,-1,-1,1,-1,1,1,-1,0],0⟩,.palette #[0,1,0,2,0,3,4,5,1,5,3,0,3,4,0],.palette #[0,1,0,2,0,3,3,4,1,4,3,0,3,3,0],.palette #[0,1,0,2,0,3,4,5,1,5,2,0,2,4,0]]
private def rows : List (Job × Nat) := [((c16,(.cut 0)),0),((c17,(.cut 0)),1),((c18,(.cut 0)),2),((c19,(.cut 0)),3),((c20,(.cut 0)),4),((c21,(.cut 0)),5),((c22,(.cut 0)),6),((c23,(.cut 0)),7),((c24,(.cut 0)),8),((c25,(.cut 0)),8),((c26,(.cut 0)),8),((c27,(.cut 0)),8),((c28,(.cut 0)),9),((c29,(.cut 0)),10),((c30,(.cut 0)),11),((c31,(.cut 0)),5)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C16To31
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L14.C16To31.rejects
