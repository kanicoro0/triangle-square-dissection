import PolygonDissection.ExteriorSupportParts.Support1P0L12
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J0
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J8
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J16
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J24
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J32
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J40
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J48
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J56
import PolygonDissection.ExteriorSupportParts.Extra1P0L12J64
namespace PolygonDissection.ExteriorPortWords.Search.Extra1P0L12
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open OddDual
def rows : List (Job × Nat) := Support1P0L12.rows ++ (Extra1P0L12J0.rows ++ (Extra1P0L12J8.rows ++ (Extra1P0L12J16.rows ++ (Extra1P0L12J24.rows ++ (Extra1P0L12J32.rows ++ (Extra1P0L12J40.rows ++ (Extra1P0L12J48.rows ++ (Extra1P0L12J56.rows ++ (Extra1P0L12J64.rows)))))))))
theorem refuted {j : Job} (h : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted Support1P0L12.record.model j := by
  simp only [rows,List.any_append,Bool.or_eq_true] at h
  rcases h with h|h|h|h|h|h|h|h|h|h
  · exact Support1P0L12.refuted h
  · exact Extra1P0L12J0.refuted h
  · exact Extra1P0L12J8.refuted h
  · exact Extra1P0L12J16.refuted h
  · exact Extra1P0L12J24.refuted h
  · exact Extra1P0L12J32.refuted h
  · exact Extra1P0L12J40.refuted h
  · exact Extra1P0L12J48.refuted h
  · exact Extra1P0L12J56.refuted h
  · exact Extra1P0L12J64.refuted h
end PolygonDissection.ExteriorPortWords.Search.Extra1P0L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Extra1P0L12.refuted
