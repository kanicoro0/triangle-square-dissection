import PolygonDissection.ExteriorHeavyParts.BData
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.C728To728
open OddDual
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def c728 : List Block := [⟨320,2,24768⟩,⟨168480,1,187824⟩,⟨25738,1,211791⟩,⟨67605,1,99903⟩]
def covers := [c728]
private def nodes : Array Node := #[.palette #[0,1,0,1,0,2,3,4,3,5,4,6,5,4,4,5,6,5],.palette #[0,1,0,1,0,2,3,1,4,2,1,0,2,1,5,6,0,2],.palette #[0,1,0,1,0,2,3,4,5,6,4,7,6,1,1,2,0,2],.palette #[0,1,0,1,0,2,3,1,4,2,1,0,2,5,5,6,7,6],.palette #[0,1,0,1,0,2,3,4,5,6,4,7,6,4,8,9,7,6],.palette #[0,1,0,1,0,2,3,1,3,2,1,0,2,4,1,2,5,6],.palette #[0,1,0,1,0,2,3,4,3,5,4,6,5,1,4,5,0,2],.palette #[0,1,0,1,0,2,3,1,3,4,1,0,2,1,1,4,0,2],.palette #[0,1,0,1,0,2,3,4,3,2,1,0,2,1,4,2,0,2],.pivot 8 [(⟨8,12,true⟩,7),(⟨8,17,false⟩,8)],.dual ⟨#[1,-1,1,-1,-1,-1,1,-1,-1],0⟩,.dual ⟨#[-1,1,1,-1,-1,-1,1,-1,-1],0⟩,.palette #[0,1,0,1,2,3,4,1,4,3,1,2,3,1,1,3,0,3],.palette #[0,1,0,1,0,2,3,4,3,2,4,0,2,4,4,2,0,2],.pivot 9 [(⟨0,9,true⟩,10),(⟨1,9,false⟩,10),(⟨2,9,true⟩,11),(⟨3,9,false⟩,12),(⟨9,16,false⟩,13)],.pivot 8 [(⟨8,11,false⟩,14),(⟨8,12,true⟩,7),(⟨8,17,false⟩,8)],.palette #[0,1,2,1,2,3,4,1,4,3,1,0,3,1,1,3,2,3],.pivot 9 [(⟨0,9,true⟩,16),(⟨1,9,false⟩,10),(⟨2,9,true⟩,11),(⟨3,9,false⟩,11),(⟨9,16,false⟩,13)],.pivot 8 [(⟨8,11,false⟩,17),(⟨8,12,true⟩,7),(⟨8,17,false⟩,8)],.pivot 4 [(⟨4,10,false⟩,15),(⟨4,15,false⟩,18)]]
private def rows : List (Job × Nat) := [((c728,(.cut 1)),0),((c728,(.cut 11)),1),((c728,(.cut 13)),2),((c728,(.cut 3)),3),((c728,(.cut 5)),4),((c728,(.cut 7)),5),((c728,(.cut 9)),6),((c728,.anchor),9),((c728,.half),19)]
private theorem checked : jobsCheck record.model nodes 4 rows=true := by decide +kernel
theorem rejects : Rejects record.model covers := rejects_jobs checked (by decide +kernel)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.C728To728
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.C728To728.rejects
