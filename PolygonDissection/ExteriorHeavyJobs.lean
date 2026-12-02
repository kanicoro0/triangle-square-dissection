import PolygonDissection.ExteriorSupportTree

namespace PolygonDissection.ExteriorPortWords.Search.OddDual

/-- Each listed partition must have a checked job for every original ban. -/
theorem rejects_jobs {m : Model} {bs : List (List Block)} {nodes fuel rows}
    (h : jobsCheck m nodes fuel rows=true)
    (covers : bs.all (fun cs => (bansFor m).all fun b => rows.any (fun x => decide (x.1=(cs,b))))=true) :
    Rejects m bs := by
  intro cs hc b hb
  exact certified_job h (List.all_eq_true.mp (List.all_eq_true.mp covers cs hc) b hb)

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.rejects_jobs
