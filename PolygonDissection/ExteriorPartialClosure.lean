import PolygonDissection.ExteriorCoverPrefix
import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorFixedLinks

namespace PolygonDissection.ExteriorPortWords.Search
open private order_character aligned from PolygonDissection.ExteriorFixedLinks

private theorem pairing_restrict {m prior bs b k todo acc ps}
    (sub : prior ⊆ bs) (pa : Pairing m bs b k todo acc ps) :
    Pairing m prior b k todo acc ps := by
  induction pa with
  | done => exact .done
  | step mem legal _ ih =>
    obtain ⟨ban,rows⟩ := (order_character ..).mp legal
    refine .step mem ((order_character ..).mpr ⟨ban,?_⟩) ih
    intro e he
    exact List.all_eq_true.mpr fun c hc => List.all_eq_true.mp (rows e he) c (sub hc)

/-- Dropping block tests preserves the identical matching, metric and site labels. -/
theorem OddDual.Job.Refuted.of_subset {m prior bs b}
    (small : OddDual.Job.Refuted m (prior,b)) (sub : prior ⊆ bs) :
    OddDual.Job.Refuted m (bs,b) := by
  intro ps pa metric sites
  apply small ps (pairing_restrict sub pa) metric
  intro lab inv
  exact List.all_eq_true.mpr fun c hc => List.all_eq_true.mp (sites lab inv) c (sub hc)

theorem Cover.prior_subset {m fuel rem prior out} (co : Cover m fuel rem prior out) : prior ⊆ out := by
  induction co with
  | done => exact fun _ h => h
  | step _ _ _ _ ih => exact fun _ h => ih (List.mem_cons_of_mem _ h)

/-- No census of the descendants is needed when the prefix itself is impossible. -/
theorem CoverBook.closed_of_partial {m prior fuel rem}
    (roots : ∀ b ∈ bansFor m, OddDual.Job.Refuted m (prior,b)) :
    CoverBook.Closed m fuel rem prior := by
  intro out co b hb
  exact (roots b hb).of_subset co.prior_subset

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.closed_of_partial
