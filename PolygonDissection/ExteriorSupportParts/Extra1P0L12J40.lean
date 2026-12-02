import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J40
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c57 : List Block := [⟨288,2,240⟩,⟨648,1,1484⟩,⟨4098,2,12291⟩,⟨27733,1,13631⟩]
private def c58 : List Block := [⟨936,1,1340⟩,⟨4098,2,12291⟩,⟨27733,1,13631⟩]
private def c59 : List Block := [⟨672,1,1520⟩,⟨4362,2,12495⟩,⟨27733,1,13631⟩]
private def c60 : List Block := [⟨648,1,1484⟩,⟨4386,2,12531⟩,⟨27733,1,13631⟩]
private def c61 : List Block := [⟨288,2,240⟩,⟨4746,1,13775⟩,⟨27733,1,13631⟩]
private def nodes : Array Node := #[.dual ⟨#[0,1,0,0,-1,0,-1,0],0⟩,.pivot 2 [(⟨2,8,true⟩,0),(⟨2,10,false⟩,0)],.palette #[0,1,0,2,0,2,3,4,4,4,5,5,6,5,5],.dual ⟨#[0,0,1,0,-1,0,-1,0],0⟩,.pivot 4 [(⟨4,8,true⟩,3),(⟨4,10,false⟩,3)],.palette #[0,1,0,1,0,2,3,4,5,4,6,6,4,6,6],.palette #[0,1,2,1,0,3,4,1,5,1,2,2,1,2,2],.dual ⟨#[-1,-1,0,0,1,1,1,-1],0⟩,.pivot 0 [(⟨0,3,true⟩,6),(⟨0,8,true⟩,7),(⟨0,10,false⟩,7),(⟨0,12,true⟩,7),(⟨0,13,false⟩,7)]]
def rows : List (Job × Nat) := [((c57,.anchor),1),((c58,(.cut 1)),2),((c59,.anchor),4),((c59,.half),4),((c60,.anchor),1),((c60,.half),1),((c61,(.cut 1)),5),((c61,.anchor),8)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J40
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J40.refuted
