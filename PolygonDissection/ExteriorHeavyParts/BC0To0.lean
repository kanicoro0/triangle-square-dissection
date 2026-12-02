import PolygonDissection.ExteriorHeavyParts.BData
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.C0To0
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c0 : List Block := [⟨163840,2,184320⟩,⟨81920,2,110592⟩,⟨8256,2,221184⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨2069,1,1599⟩]
def covers := [c0]
private def nodes : Array Node := #[.palette #[0,1,0,2,3,4,5,6,7,6,8,9,8,5,10,11,10,11],.palette #[0,1,0,2,0,3,4,5,6,5,3,0,3,7,8,9,10,11],.palette #[0,1,0,2,0,3,4,5,6,5,3,0,3,4,7,8,7,8],.palette #[0,1,0,2,3,4,5,6,7,6,8,9,8,10,11,12,13,14],.palette #[0,1,2,3,0,4,5,6,7,6,4,0,4,5,8,9,8,9]]
private def rows : List (Job × Nat) := [((c0,(.cut 1)),0),((c0,(.cut 11)),1),((c0,(.cut 13)),0),((c0,(.cut 3)),2),((c0,(.cut 5)),3),((c0,(.cut 7)),1),((c0,(.cut 9)),3),((c0,.anchor),2),((c0,.half),4)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_jobs checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.C0To0
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.C0To0.rejects
