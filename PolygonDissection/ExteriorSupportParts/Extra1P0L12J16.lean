import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J16
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c27 : List Block := [⟨8480,2,6384⟩,⟨648,1,1484⟩,⟨23639,1,7484⟩]
private def c29 : List Block := [⟨672,1,1520⟩,⟨8456,2,6348⟩,⟨23639,1,7484⟩]
private def c30 : List Block := [⟨288,2,240⟩,⟨8840,1,7628⟩,⟨23639,1,7484⟩]
private def c32 : List Block := [⟨8864,1,7664⟩,⟨258,2,195⟩,⟨23645,1,7475⟩]
private def c34 : List Block := [⟨8480,2,6384⟩,⟨642,1,1475⟩,⟨23645,1,7475⟩]
private def nodes : Array Node := #[.dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,.pivot 2 [(⟨2,8,true⟩,0),(⟨2,10,false⟩,0)],.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,2),(⟨4,10,false⟩,2)],.dual ⟨#[-1,1,0,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩,.pivot 11 [(⟨3,11,false⟩,4),(⟨10,11,true⟩,5)],.pivot 11 [(⟨3,11,false⟩,4),(⟨8,11,false⟩,5)],.palette #[0,0,0,1,0,2,3,4,5,4,0,0,0,1,0],.pivot 3 [(⟨3,8,false⟩,4),(⟨3,10,true⟩,4),(⟨3,12,true⟩,8)],.pivot 3 [(⟨3,8,false⟩,5),(⟨3,10,true⟩,5),(⟨3,11,false⟩,8)],.pivot 2 [(⟨2,8,true⟩,6),(⟨2,10,false⟩,7),(⟨2,11,true⟩,9),(⟨2,12,false⟩,10)],.dual ⟨#[0,-1,1,0,-1,1,-1,-1],0⟩,.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩,.pivot 11 [(⟨5,11,false⟩,12),(⟨10,11,true⟩,13)],.pivot 11 [(⟨5,11,false⟩,12),(⟨8,11,false⟩,13)],.palette #[0,1,0,0,0,2,3,4,5,4,0,0,0,2,0],.pivot 5 [(⟨5,8,false⟩,12),(⟨5,10,true⟩,12),(⟨5,12,true⟩,16)],.pivot 5 [(⟨5,8,false⟩,13),(⟨5,10,true⟩,13),(⟨5,11,false⟩,16)],.pivot 4 [(⟨4,8,true⟩,14),(⟨4,10,false⟩,15),(⟨4,11,true⟩,17),(⟨4,12,false⟩,18)],.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,20),(⟨0,10,false⟩,20)]]
def rows : List (Job × Nat) := [((c27,.anchor),1),((c27,.half),1),((c29,.anchor),3),((c29,.half),3),((c30,.anchor),11),((c32,.anchor),19),((c34,.anchor),21),((c34,.half),21)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J16
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J16.refuted
