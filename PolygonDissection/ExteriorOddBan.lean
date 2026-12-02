import PolygonDissection.ExteriorAllBans
import PolygonDissection.ExteriorRenamedCheck

namespace PolygonDissection.ExteriorPortWords.Search.OddDual

/-- A cut that separates an odd number of leaves cannot contain the
same number of ends on both sides of every matched pair. -/
def oddBan (m : Model) : Ban → Bool
  | .cut mask => ((List.range m.leaves.length).countP
      (fun i => mask.testBit m.leaves[i]!.group)) % 2 == 1
  | _ => false

theorem oddBan_refutes {m b cs} (odd : oddBan m b=true) : Job.Refuted m (cs,b) := by
  cases b with
  | half => contradiction
  | anchor => contradiction
  | cut mask =>
    intro ps pa _ _
    obtain ⟨added,picks,full,valid⟩ := pairing_picks pa
    simp only [List.append_nil] at picks
    subst added
    have even := MatchedParity.even_occurrences full (fun i => mask.testBit m.leaves[i]!.group) (by
      intro p hp
      have ok := valid p hp
      by_contra neq
      have bad : (mask.testBit m.leaves[p.first]!.group != mask.testBit m.leaves[p.second]!.group)=true :=
        bne_iff_ne.mpr neq
      change orderOK m cs (.cut mask) p=true at ok
      simp only [orderOK,Id.run,bad,if_true] at ok
      exact Bool.noConfusion ok)
    change ((_ % 2) == 1)=true at odd
    rw [even] at odd
    contradiction

/-- Model-wide parity obstructions are discharged once, independently
of the given component partition. All remaining bans use original jobs. -/
theorem rejects_even {m : Model} {bs : List (List Block)} {nodes fuel rows}
    (h : jobsCheck m nodes fuel rows=true)
    (cover : bs.all (fun cs => rows.any (fun x => decide (x.1=(cs,.cut 0))) ||
      (bansFor m).all (fun b => oddBan m b || rows.any (fun x => decide (x.1=(cs,b)))))=true) :
    Rejects m bs := by
  intro cs hc b hb
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp cover cs hc) with whole|specific
  · exact all_of_unrestricted (certified_job h whole) b
  · rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp specific b hb) with odd|row
    · exact oddBan_refutes odd
    · exact certified_job h row

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.rejects_even
