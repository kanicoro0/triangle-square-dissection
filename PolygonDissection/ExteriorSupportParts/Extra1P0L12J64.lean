import PolygonDissection.ExteriorSupportParts.Support1P0L12
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J64
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
private def c74 : List Block := [⟨264,2,204⟩,⟨642,1,1475⟩,⟨31861,1,1295⟩]
private def nodes : Array Node := #[.dual ⟨#[1,0,0,0,-1,0,-1,0],0⟩,.pivot 0 [(⟨0,8,true⟩,0),(⟨0,10,false⟩,0)]]
def rows : List (Job × Nat) := [((c74,.anchor),1)]
private theorem checked : jobsCheck Support1P0L12.record.model nodes 4 rows=true := by decide +kernel
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j :=
  certified_job checked h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J64
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12J64.refuted
