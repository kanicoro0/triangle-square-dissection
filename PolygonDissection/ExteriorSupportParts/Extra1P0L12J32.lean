import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J32
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c44 : List Block := [⟨264,2,204⟩,⟨8834,1,7619⟩,⟨23669,1,7439⟩]
private def c49 : List Block := [⟨672,1,1520⟩,⟨4104,2,12300⟩,⟨258,2,195⟩,⟨27733,1,13631⟩]
private def c50 : List Block := [⟨4776,1,13820⟩,⟨258,2,195⟩,⟨27733,1,13631⟩]
private def c51 : List Block := [⟨4128,2,12336⟩,⟨264,2,204⟩,⟨642,1,1475⟩,⟨27733,1,13631⟩]
private def c52 : List Block := [⟨288,2,240⟩,⟨4104,2,12300⟩,⟨642,1,1475⟩,⟨27733,1,13631⟩]
private def c54 : List Block := [⟨4128,2,12336⟩,⟨906,1,1295⟩,⟨27733,1,13631⟩]
private def c55 : List Block := [⟨4104,2,12300⟩,⟨930,1,1331⟩,⟨27733,1,13631⟩]
private def c56 : List Block := [⟨672,1,1520⟩,⟨264,2,204⟩,⟨4098,2,12291⟩,⟨27733,1,13631⟩]
private def nodes : Array Node := #[.dual ⟨#[1,0,-1,0,-1,1,-1,-1],0⟩,.dual ⟨#[-1,0,-1,0,1,1,1,-1],0⟩,.pivot 11 [(⟨1,11,false⟩,0),(⟨10,11,true⟩,1)],.pivot 11 [(⟨1,11,false⟩,0),(⟨8,11,false⟩,1)],.palette #[0,1,0,2,0,0,3,4,5,4,0,0,0,1,0],.pivot 1 [(⟨1,8,false⟩,0),(⟨1,10,true⟩,0),(⟨1,12,true⟩,4)],.pivot 1 [(⟨1,8,false⟩,1),(⟨1,10,true⟩,1),(⟨1,11,false⟩,4)],.pivot 0 [(⟨0,8,true⟩,2),(⟨0,10,false⟩,3),(⟨0,11,true⟩,5),(⟨0,12,false⟩,6)],.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,8),(⟨4,10,false⟩,8)],.palette #[0,1,0,2,0,2,3,4,5,4,6,6,4,6,6],.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,11),(⟨0,10,false⟩,11)],.palette #[0,1,0,1,0,2,3,4,4,4,5,5,6,5,5],.palette #[0,1,0,2,0,1,3,4,4,4,5,5,6,5,5]]
def rows : List (Job × Nat) := [((c44,.anchor),7),((c49,.anchor),9),((c50,(.cut 1)),10),((c51,.anchor),12),((c52,.anchor),12),((c54,(.cut 1)),13),((c55,(.cut 1)),14),((c56,.anchor),9)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J32
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J32.refuted
