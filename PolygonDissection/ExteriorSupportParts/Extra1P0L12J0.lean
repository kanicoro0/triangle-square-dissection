import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J0
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c5 : List Block := [⟨672,1,1520⟩,⟨16648,2,10444⟩,⟨15447,1,11580⟩]
private def c6 : List Block := [⟨288,2,240⟩,⟨17032,1,11724⟩,⟨15447,1,11580⟩]
private def c8 : List Block := [⟨17056,1,11760⟩,⟨258,2,195⟩,⟨15453,1,11571⟩]
private def c10 : List Block := [⟨16672,2,10480⟩,⟨642,1,1475⟩,⟨15453,1,11571⟩]
private def c12 : List Block := [⟨672,1,1520⟩,⟨16642,2,10435⟩,⟨15453,1,11571⟩]
private def nodes : Array Node := #[.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,0),(⟨4,10,false⟩,0)],.dual ⟨#[-1,1,0,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩,.pivot 11 [(⟨3,11,true⟩,2),(⟨10,11,false⟩,3)],.pivot 11 [(⟨3,11,true⟩,2),(⟨8,11,true⟩,3)],.palette #[0,0,0,1,0,2,3,4,5,4,0,0,0,0,1],.pivot 3 [(⟨3,8,false⟩,2),(⟨3,10,true⟩,2),(⟨3,13,false⟩,6)],.pivot 3 [(⟨3,8,false⟩,3),(⟨3,10,true⟩,3),(⟨3,11,true⟩,6)],.pivot 2 [(⟨2,8,true⟩,4),(⟨2,10,false⟩,5),(⟨2,11,false⟩,7),(⟨2,13,true⟩,8)],.dual ⟨#[0,-1,1,0,-1,1,-1,-1],0⟩,.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩,.pivot 11 [(⟨5,11,true⟩,10),(⟨10,11,false⟩,11)],.pivot 11 [(⟨5,11,true⟩,10),(⟨8,11,true⟩,11)],.palette #[0,1,0,0,0,2,3,4,5,4,0,0,0,0,2],.pivot 5 [(⟨5,8,false⟩,10),(⟨5,10,true⟩,10),(⟨5,13,false⟩,14)],.pivot 5 [(⟨5,8,false⟩,11),(⟨5,10,true⟩,11),(⟨5,11,true⟩,14)],.pivot 4 [(⟨4,8,true⟩,12),(⟨4,10,false⟩,13),(⟨4,11,false⟩,15),(⟨4,13,true⟩,16)],.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,18),(⟨0,10,false⟩,18)]]
def rows : List (Job × Nat) := [((c5,.anchor),1),((c5,.half),1),((c6,.anchor),9),((c8,.anchor),17),((c10,.anchor),19),((c10,.half),19),((c12,.anchor),1),((c12,.half),1)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J0
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J0.refuted
