import PolygonDissection.ExteriorHeavyJobs
import PolygonDissection.ExteriorRenamedCheck

namespace PolygonDissection.ExteriorPortWords.Search.OddDual
open private order_split from PolygonDissection.ExteriorRenamedCheck

private theorem unrestricted_pairing {m bs b k todo acc ps} (h : Pairing m bs b k todo acc ps) :
    Pairing m bs (.cut 0) k todo acc ps := by
  induction h with
  | done => exact .done
  | step mem legal _ ih => exact .step mem ((order_split ..).mp legal).2 ih

theorem all_of_unrestricted {m bs} (root : Job.Refuted m (bs,.cut 0)) :
    ∀ b, Job.Refuted m (bs,b) := by
  intro b ps pa metric site
  exact root ps (unrestricted_pairing pa) metric site

/-- Each original ban is covered either directly or by a single job on
the full unbanned support. The metric and site witness are unchanged. -/
theorem rejects_shared {m : Model} {bs : List (List Block)} {nodes fuel rows}
    (h : jobsCheck m nodes fuel rows=true)
    (cover : bs.all (fun cs => rows.any (fun x => decide (x.1=(cs,.cut 0))) ||
      (bansFor m).all (fun b => rows.any (fun x => decide (x.1=(cs,b)))))=true) :
    Rejects m bs := by
  intro cs hc b hb
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp cover cs hc) with whole|specific
  · exact all_of_unrestricted (certified_job h whole) b
  · exact certified_job h (List.all_eq_true.mp specific b hb)

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.rejects_shared
