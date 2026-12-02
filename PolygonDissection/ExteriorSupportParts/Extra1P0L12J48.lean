import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J48
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c62 : List Block := [⟨264,2,204⟩,⟨4770,1,13811⟩,⟨27733,1,13631⟩]
private def c64 : List Block := [⟨672,1,1520⟩,⟨4104,2,12300⟩,⟨27991,1,13820⟩]
private def c65 : List Block := [⟨4128,2,12336⟩,⟨642,1,1475⟩,⟨27997,1,13811⟩]
private def c66 : List Block := [⟨672,1,1520⟩,⟨4098,2,12291⟩,⟨27997,1,13811⟩]
private def nodes : Array Node := #[.palette #[0,1,0,2,0,1,3,4,5,4,6,6,4,6,6],.palette #[0,1,2,3,2,1,4,1,5,1,0,0,1,0,0],.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.pivot 1 [(⟨1,4,true⟩,1),(⟨1,8,false⟩,2),(⟨1,10,true⟩,2),(⟨1,12,false⟩,2),(⟨1,13,true⟩,2)],.dual ⟨#[0,0,1,-1,-1,0,-1,0],0⟩,.dual ⟨#[0,0,-1,1,-1,0,1,0],0⟩,.pivot 8 [(⟨4,8,true⟩,4),(⟨5,8,false⟩,4),(⟨8,10,true⟩,5)],.dual ⟨#[0,-1,0,0,0,1,0,-1],0⟩,.dual ⟨#[1,-1,0,0,0,-1,0,-1],0⟩,.pivot 0 [(⟨0,1,false⟩,7),(⟨0,9,false⟩,8),(⟨0,9,true⟩,8),(⟨0,11,false⟩,8),(⟨0,11,true⟩,8)],.dual ⟨#[1,0,0,-1,-1,0,-1,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0],0⟩,.pivot 8 [(⟨0,8,true⟩,10),(⟨1,8,false⟩,10),(⟨8,10,true⟩,11)],.dual ⟨#[0,0,-1,0,0,1,0,-1],0⟩,.dual ⟨#[0,1,-1,0,0,-1,0,-1],0⟩,.pivot 2 [(⟨2,3,false⟩,13),(⟨2,9,false⟩,14),(⟨2,9,true⟩,14),(⟨2,11,false⟩,14),(⟨2,11,true⟩,14)],.dual ⟨#[-1,0,0,0,0,1,0,-1],0⟩,.dual ⟨#[-1,1,0,0,0,-1,0,-1],0⟩,.pivot 2 [(⟨2,3,false⟩,16),(⟨2,9,false⟩,17),(⟨2,9,true⟩,17),(⟨2,11,false⟩,17),(⟨2,11,true⟩,17)]]
def rows : List (Job × Nat) := [((c62,(.cut 1)),0),((c62,.anchor),3),((c64,.anchor),6),((c64,.half),9),((c65,.anchor),12),((c65,.half),15),((c66,.anchor),6),((c66,.half),18)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J48
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J48.refuted
