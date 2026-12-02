import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J24
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c36 : List Block := [⟨672,1,1520⟩,⟨8450,2,6339⟩,⟨23645,1,7475⟩]
private def c37 : List Block := [⟨288,2,240⟩,⟨8834,1,7619⟩,⟨23645,1,7475⟩]
private def c39 : List Block := [⟨8840,1,7628⟩,⟨258,2,195⟩,⟨23669,1,7439⟩]
private def c41 : List Block := [⟨8456,2,6348⟩,⟨642,1,1475⟩,⟨23669,1,7439⟩]
private def c43 : List Block := [⟨648,1,1484⟩,⟨8450,2,6339⟩,⟨23669,1,7439⟩]
private def nodes : Array Node := #[.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,0),(⟨4,10,false⟩,0)],.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩,.pivot 11 [(⟨1,11,false⟩,2),(⟨10,11,true⟩,3)],.pivot 11 [(⟨1,11,false⟩,2),(⟨8,11,false⟩,3)],.palette #[0,1,0,0,0,2,3,4,5,4,0,0,0,1,0],.pivot 1 [(⟨1,8,false⟩,2),(⟨1,10,true⟩,2),(⟨1,12,true⟩,6)],.pivot 1 [(⟨1,8,false⟩,3),(⟨1,10,true⟩,3),(⟨1,11,false⟩,6)],.pivot 0 [(⟨0,8,true⟩,4),(⟨0,10,false⟩,5),(⟨0,11,true⟩,7),(⟨0,12,false⟩,8)],.dual ⟨#[0,1,-1,0,-1,1,-1,-1],0⟩,.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩,.pivot 11 [(⟨3,11,false⟩,10),(⟨10,11,true⟩,11)],.pivot 11 [(⟨3,11,false⟩,10),(⟨8,11,false⟩,11)],.palette #[0,1,0,2,0,0,3,4,5,4,0,0,0,2,0],.pivot 3 [(⟨3,8,false⟩,10),(⟨3,10,true⟩,10),(⟨3,12,true⟩,14)],.pivot 3 [(⟨3,8,false⟩,11),(⟨3,10,true⟩,11),(⟨3,11,false⟩,14)],.pivot 2 [(⟨2,8,true⟩,12),(⟨2,10,false⟩,13),(⟨2,11,true⟩,15),(⟨2,12,false⟩,16)],.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,18),(⟨0,10,false⟩,18)],.dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,.pivot 2 [(⟨2,8,true⟩,20),(⟨2,10,false⟩,20)]]
def rows : List (Job × Nat) := [((c36,.anchor),1),((c36,.half),1),((c37,.anchor),9),((c39,.anchor),17),((c41,.anchor),19),((c41,.half),19),((c43,.anchor),21),((c43,.half),21)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J24
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J24.refuted
