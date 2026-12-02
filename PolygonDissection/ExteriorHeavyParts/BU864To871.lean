import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorAllBans
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.U864To871
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c864 : List Block := [⟨131072,2,163840⟩,⟨5184,1,28416⟩,⟨936,1,2364⟩,⟨124951,1,190012⟩]
def c865 : List Block := [⟨131072,2,163840⟩,⟨5152,1,3888⟩,⟨968,1,26892⟩,⟨124951,1,190012⟩]
def c866 : List Block := [⟨704,1,27072⟩,⟨131360,2,164080⟩,⟨5128,1,3852⟩,⟨124951,1,190012⟩]
def c867 : List Block := [⟨320,2,24768⟩,⟨131744,1,166384⟩,⟨5128,1,3852⟩,⟨124951,1,190012⟩]
def c868 : List Block := [⟨131072,2,163840⟩,⟨704,1,27072⟩,⟨5416,1,4092⟩,⟨124951,1,190012⟩]
def c869 : List Block := [⟨131072,2,163840⟩,⟨5152,1,3888⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨125013,1,165439⟩]
def c870 : List Block := [⟨136224,1,167728⟩,⟨648,1,2508⟩,⟨258,2,195⟩,⟨125013,1,165439⟩]
def c871 : List Block := [⟨131744,1,166384⟩,⟨5128,1,3852⟩,⟨258,2,195⟩,⟨125013,1,165439⟩]
def covers := [c864,c865,c866,c867,c868,c869,c870,c871]
private def nodes : Array Node := #[.palette #[0,0,0,1,0,1,2,3,3,3,2,0,2,0,0,0,0,4],.palette #[0,0,0,1,0,2,1,3,3,3,2,0,2,0,0,0,0,4],.palette #[0,0,0,1,0,2,3,4,5,4,1,0,1,0,0,0,0,2],.palette #[0,0,0,1,0,1,2,3,1,3,1,0,1,0,0,0,0,4],.palette #[0,1,0,2,0,3,4,5,6,5,3,0,3,4,4,4,4,7],.palette #[0,1,0,2,0,3,0,4,5,4,3,0,3,0,0,0,0,3],.palette #[0,1,0,2,0,3,0,4,5,4,2,0,2,0,0,0,0,3]]
private def rows : List (Job × Nat) := [((c864,(.cut 0)),0),((c865,(.cut 0)),1),((c866,(.cut 0)),2),((c867,(.cut 0)),2),((c868,(.cut 0)),3),((c869,(.cut 0)),4),((c870,(.cut 0)),5),((c871,(.cut 0)),6)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_shared checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.U864To871
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.U864To871.rejects
