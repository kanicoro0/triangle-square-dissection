import PolygonDissection.ExteriorSupportTree

namespace PolygonDissection.ExteriorPortWords.Search.Support1P0L12
open OddDual
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def record : Record :=
  ⟨0,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,2,9⟩,⟨true,2,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,7,1,6,false⟩,⟨13,14,2,7,false⟩,⟨12,13,2,7,true⟩,⟨14,12,2,7,true⟩],3⟩,
   []⟩
theorem model_eq : lookup 1 0 12=some record.model := by decide +kernel
def nodes : Array Node := #[
  .dual ⟨#[-1,0,1,0,-1,1,-1,-1],0⟩,
  .dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,
  .pivot 11 [(⟨5,11,true⟩,0),(⟨10,11,false⟩,1)],
  .pivot 11 [(⟨5,11,true⟩,0),(⟨8,11,true⟩,1)],
  .palette #[12,12,12,3,12,14,6,9,8,9,12,12,12,12,14],
  .pivot 5 [(⟨5,8,false⟩,0),(⟨5,10,true⟩,0),(⟨5,13,false⟩,4)],
  .pivot 5 [(⟨5,8,false⟩,1),(⟨5,10,true⟩,1),(⟨5,11,true⟩,4)],
  .pivot 4 [(⟨4,8,true⟩,2),(⟨4,10,false⟩,3),(⟨4,11,false⟩,5),(⟨4,13,true⟩,6)],
  .dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,
  .pivot 2 [(⟨2,8,true⟩,8),(⟨2,10,false⟩,8)],
  .palette #[2,1,2,12,14,12,6,12,8,12,14,14,12,14,14],
  .dual ⟨#[0,-1,-1,0,1,1,1,-1],0⟩,
  .pivot 2 [(⟨2,5,true⟩,10),(⟨2,8,true⟩,11),(⟨2,10,false⟩,11),(⟨2,12,true⟩,11),(⟨2,13,false⟩,11)],
  .dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,
  .pivot 0 [(⟨0,8,true⟩,13),(⟨0,10,false⟩,13)],
  .dual ⟨#[0,0,-1,0,0,1,0,-1],0⟩,
  .dual ⟨#[1,0,-1,0,0,-1,0,-1],0⟩,
  .pivot 0 [(⟨0,1,false⟩,15),(⟨0,9,false⟩,16),(⟨0,9,true⟩,16),(⟨0,11,false⟩,16),(⟨0,11,true⟩,16)],
  .dual ⟨#[0,1,0,-1,-1,0,-1,0],0⟩,
  .dual ⟨#[0,-1,0,1,-1,0,1,0],0⟩,
  .pivot 8 [(⟨2,8,true⟩,18),(⟨3,8,false⟩,18),(⟨8,10,true⟩,19)],
  .dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,
  .pivot 4 [(⟨4,8,true⟩,21),(⟨4,10,false⟩,21)]]
def rows : List (Job × Nat) := [
  (([⟨17056,1,11760⟩,⟨264,2,204⟩,⟨15447,1,11580⟩],.anchor),7),
  (([⟨16672,2,10480⟩,⟨648,1,1484⟩,⟨15447,1,11580⟩],.half),9),
  (([⟨16672,2,10480⟩,⟨648,1,1484⟩,⟨15447,1,11580⟩],.anchor),9),
  (([⟨4128,2,12336⟩,⟨648,1,1484⟩,⟨258,2,195⟩,⟨27733,1,13631⟩],.anchor),9),
  (([⟨4776,1,13820⟩,⟨258,2,195⟩,⟨27733,1,13631⟩],.anchor),12),
  (([⟨4392,2,12540⟩,⟨642,1,1475⟩,⟨27733,1,13631⟩],.half),14),
  (([⟨4392,2,12540⟩,⟨642,1,1475⟩,⟨27733,1,13631⟩],.anchor),14),
  (([⟨4128,2,12336⟩,⟨648,1,1484⟩,⟨27991,1,13820⟩],.half),17),
  (([⟨4128,2,12336⟩,⟨648,1,1484⟩,⟨27991,1,13820⟩],.anchor),20),
  (([⟨672,1,1520⟩,⟨264,2,204⟩,⟨31831,1,1340⟩],.anchor),22)]
theorem checked : jobsCheck record.model nodes 3 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) :
    Job.Refuted record.model j := certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Support1P0L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Support1P0L12.refuted
