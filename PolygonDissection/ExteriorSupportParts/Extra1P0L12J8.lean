import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J8
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c13 : List Block := [⟨288,2,240⟩,⟨17026,1,11715⟩,⟨15453,1,11571⟩]
private def c15 : List Block := [⟨17032,1,11724⟩,⟨258,2,195⟩,⟨15477,1,11535⟩]
private def c17 : List Block := [⟨16648,2,10444⟩,⟨642,1,1475⟩,⟨15477,1,11535⟩]
private def c19 : List Block := [⟨648,1,1484⟩,⟨16642,2,10435⟩,⟨15477,1,11535⟩]
private def c20 : List Block := [⟨264,2,204⟩,⟨17026,1,11715⟩,⟨15477,1,11535⟩]
private def c25 : List Block := [⟨8864,1,7664⟩,⟨264,2,204⟩,⟨23639,1,7484⟩]
private def nodes : Array Node := #[.dual ⟨#[1,-1,0,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩,.pivot 11 [(⟨1,11,true⟩,0),(⟨10,11,false⟩,1)],.pivot 11 [(⟨1,11,true⟩,0),(⟨8,11,true⟩,1)],.palette #[0,1,0,0,0,2,3,4,5,4,0,0,0,0,1],.pivot 1 [(⟨1,8,false⟩,0),(⟨1,10,true⟩,0),(⟨1,13,false⟩,4)],.pivot 1 [(⟨1,8,false⟩,1),(⟨1,10,true⟩,1),(⟨1,11,true⟩,4)],.pivot 0 [(⟨0,8,true⟩,2),(⟨0,10,false⟩,3),(⟨0,11,false⟩,5),(⟨0,13,true⟩,6)],.dual ⟨#[0,1,-1,0,-1,1,-1,-1],0⟩,.dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩,.pivot 11 [(⟨3,11,true⟩,8),(⟨10,11,false⟩,9)],.pivot 11 [(⟨3,11,true⟩,8),(⟨8,11,true⟩,9)],.palette #[0,1,0,2,0,0,3,4,5,4,0,0,0,0,2],.pivot 3 [(⟨3,8,false⟩,8),(⟨3,10,true⟩,8),(⟨3,13,false⟩,12)],.pivot 3 [(⟨3,8,false⟩,9),(⟨3,10,true⟩,9),(⟨3,11,true⟩,12)],.pivot 2 [(⟨2,8,true⟩,10),(⟨2,10,false⟩,11),(⟨2,11,false⟩,13),(⟨2,13,true⟩,14)],.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,16),(⟨0,10,false⟩,16)],.dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,.pivot 2 [(⟨2,8,true⟩,18),(⟨2,10,false⟩,18)],.dual ⟨#[1,0,-1,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.pivot 11 [(⟨1,11,true⟩,20),(⟨10,11,false⟩,21)],.pivot 11 [(⟨1,11,true⟩,20),(⟨8,11,true⟩,21)],.palette #[0,1,0,2,0,0,3,4,5,4,0,0,0,0,1],.pivot 1 [(⟨1,8,false⟩,20),(⟨1,10,true⟩,20),(⟨1,13,false⟩,24)],.pivot 1 [(⟨1,8,false⟩,21),(⟨1,10,true⟩,21),(⟨1,11,true⟩,24)],.pivot 0 [(⟨0,8,true⟩,22),(⟨0,10,false⟩,23),(⟨0,11,false⟩,25),(⟨0,13,true⟩,26)],.dual ⟨#[-1,0,1,0,-1,1,-1,-1],0⟩,.pivot 11 [(⟨5,11,false⟩,28),(⟨10,11,true⟩,21)],.pivot 11 [(⟨5,11,false⟩,28),(⟨8,11,false⟩,21)],.palette #[0,0,0,1,0,2,3,4,5,4,0,0,0,2,0],.pivot 5 [(⟨5,8,false⟩,28),(⟨5,10,true⟩,28),(⟨5,12,true⟩,31)],.pivot 5 [(⟨5,8,false⟩,21),(⟨5,10,true⟩,21),(⟨5,11,false⟩,31)],.pivot 4 [(⟨4,8,true⟩,29),(⟨4,10,false⟩,30),(⟨4,11,true⟩,32),(⟨4,12,false⟩,33)]]
def rows : List (Job × Nat) := [((c13,.anchor),7),((c15,.anchor),15),((c17,.anchor),17),((c17,.half),17),((c19,.anchor),19),((c19,.half),19),((c20,.anchor),27),((c25,.anchor),34)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J8
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J8.refuted
