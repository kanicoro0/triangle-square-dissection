import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J56
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c67 : List Block := [⟨4104,2,12300⟩,⟨642,1,1475⟩,⟨28021,1,13775⟩]
private def c68 : List Block := [⟨648,1,1484⟩,⟨4098,2,12291⟩,⟨28021,1,13775⟩]
private def c70 : List Block := [⟨288,2,240⟩,⟨648,1,1484⟩,⟨31831,1,1340⟩]
private def c71 : List Block := [⟨672,1,1520⟩,⟨258,2,195⟩,⟨31837,1,1331⟩]
private def c72 : List Block := [⟨288,2,240⟩,⟨642,1,1475⟩,⟨31837,1,1331⟩]
private def c73 : List Block := [⟨648,1,1484⟩,⟨258,2,195⟩,⟨31861,1,1295⟩]
private def nodes : Array Node := #[.dual ⟨#[1,0,0,-1,-1,0,-1,0],0⟩,.dual ⟨#[-1,0,0,1,-1,0,1,0],0⟩,.pivot 8 [(⟨0,8,true⟩,0),(⟨1,8,false⟩,0),(⟨8,10,true⟩,1)],.dual ⟨#[0,-1,0,0,0,1,0,-1],0⟩,.dual ⟨#[0,-1,1,0,0,-1,0,-1],0⟩,.pivot 4 [(⟨4,5,false⟩,3),(⟨4,9,false⟩,4),(⟨4,9,true⟩,4),(⟨4,11,false⟩,4),(⟨4,11,true⟩,4)],.dual ⟨#[0,1,0,-1,-1,0,-1,0],0⟩,.dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,.pivot 8 [(⟨2,8,true⟩,6),(⟨3,8,false⟩,6),(⟨8,10,true⟩,7)],.dual ⟨#[-1,0,0,0,0,1,0,-1],0⟩,.dual ⟨#[-1,0,1,0,0,-1,0,-1],0⟩,.pivot 4 [(⟨4,5,false⟩,9),(⟨4,9,false⟩,10),(⟨4,9,true⟩,10),(⟨4,11,false⟩,10),(⟨4,11,true⟩,10)],.dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,.pivot 2 [(⟨2,8,true⟩,12),(⟨2,10,false⟩,12)],.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,14),(⟨4,10,false⟩,14)],.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,16),(⟨0,10,false⟩,16)]]
def rows : List (Job × Nat) := [((c67,.anchor),2),((c67,.half),5),((c68,.anchor),8),((c68,.half),11),((c70,.anchor),13),((c71,.anchor),15),((c72,.anchor),17),((c73,.anchor),13)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J56
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J56.refuted
