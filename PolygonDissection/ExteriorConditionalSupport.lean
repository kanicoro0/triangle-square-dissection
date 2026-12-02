import PolygonDissection.ExteriorMixedCensus
import Mathlib.Data.List.Pairwise
import Mathlib.Data.List.Nodup

namespace PolygonDissection.ExteriorPortWords.Search.OddDual
open MatchedParity
set_option maxHeartbeats 500000

/-- The original oriented support. Only pairs with i<j can occur in
the original Pairing because its initial todo list is increasing. -/
def support (m : Model) (bs : List Block) (b : Ban) : List Pick :=
  (List.range m.leaves.length).flatMap fun j => (List.range j).flatMap fun i =>
    ([⟨i,j,false⟩,⟨i,j,true⟩] : List Pick).filter (orderOK m bs b)

def afterPick (S : List Pick) (p : Pick) := S.filter fun q =>
  decide (q=p) || q.ends.all (fun i => !p.ends.contains i)

abbrev SupportedBy (ps S : List Pick) := ∀ p∈ps, p∈S

private theorem restrict {ps S : List Pick} {n : Nat} (full : (ps.flatMap Pick.ends).Perm (List.range n))
    (hs : SupportedBy ps S) (p : Pick) (hp : p∈ps) : SupportedBy ps (afterPick S p) := by
  have nd := full.nodup_iff.mpr List.nodup_range
  have apart := (List.nodup_flatMap.mp nd).2
  intro q hq
  apply List.mem_filter.mpr
  refine ⟨hs q hq,Bool.or_eq_true_iff.mpr ?_⟩
  by_cases h : q=p
  · exact Or.inl (decide_eq_true h)
  · right; apply List.all_eq_true.mpr; intro i hi
    have dis : List.Disjoint q.ends p.ends :=
      List.Pairwise.forall (fun _ _ h => List.Disjoint.symm h) apart hq hp h
    simp only [Bool.not_eq_true',Bool.eq_false_iff,List.contains_iff_mem]
    exact fun yes => dis hi (List.contains_iff_mem.mp yes)

/-- Keep the actual complete matching and its original metric after a
pivot. The pivot may be any covered leaf, independent of pairing order. -/
theorem at_pivot {ps S : List Pick} {n : Nat} (full : (ps.flatMap Pick.ends).Perm (List.range n))
    (hs : SupportedBy ps S) (i : Nat) (bound : i<n)
    (children : ∀ p∈S, i∈p.ends → SupportedBy ps (afterPick S p) → False) : False := by
  obtain ⟨p,hp,hi⟩ := List.mem_flatMap.mp (full.mem_iff.mpr (List.mem_range.mpr bound))
  exact children p (hs p hp) hi (restrict full hs p hp)

theorem palette_support {m bs ps S lab} (hs : SupportedBy ps S)
    (ok : invariant m S lab=true) (bad : siteFits m bs lab=false) (law : SiteLaw m bs ps) : False := by
  have colors := law lab (List.all_eq_true.mpr fun p h => List.all_eq_true.mp ok p (hs p h))
  rw [bad] at colors; contradiction

/-- The weighted sum and odd parity use only the pairs that actually
occur. The selected pivot itself still contributes its full weight. -/
theorem dual_support {m ps S w} (full : (ps.flatMap Pick.ends).Perm (List.range m.leaves.length))
    (hs : SupportedBy ps S) (start : head m w=true)
    (allowed : S.all (fun p => good m w p.first p.second)=true) (len : Metric m ps) : False := by
  have ok (p) (hp : p∈ps) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp allowed p (hs p hp))
  have headOK := Bool.and_eq_true_iff.mp start
  obtain ⟨left,right⟩ := of_decide_eq_true headOK.1
  apply badLength_false (y:=w.y) _ len
  simp only [badLength,Bool.and_eq_true,Bool.or_eq_true,List.all_eq_true,List.any_eq_true,
    List.mem_map,decide_eq_true_eq]
  refine ⟨⟨⟨?_,left⟩,right⟩,?_⟩
  · rintro v ⟨p,hp,rfl⟩; exact of_decide_eq_true (ok p hp).1
  · by_cases s : strict w=true
    · exact Or.inl (of_decide_eq_true s)
    · right; by_contra absent
      have fixed (p) (hp : p∈ps) : w.mask.testBit p.first=w.mask.testBit p.second := by
        have tests := (ok p hp).2
        simp only [Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at tests
        rcases tests with (ht|h)|h
        · exact (s ht).elim
        · exact h
        · exact (absent ⟨_,⟨p,hp,rfl⟩,h⟩).elim
      have even : evenBits m.leaves.length w.mask=true := beq_iff_eq.mpr (even_occurrences full _ fixed)
      have bad := headOK.2
      rw [Bool.eq_false_iff.mpr s,even] at bad; contradiction

theorem job_of_support {m : Model} {j : Job}
    (reject : ∀ ps, (ps.flatMap Pick.ends).Perm (List.range m.leaves.length) →
      SupportedBy ps (support m j.1 j.2) → Metric m ps → SiteLaw m j.1 ps → False) : Job.Refuted m j := by
  intro ps pa len sites
  obtain ⟨added,picks,full,valid⟩ := pairing_picks pa
  simp only [List.append_nil] at picks
  subst added
  refine reject ps full (fun p hp => ?_) len sites
  have lt := pairing_increasing pa List.pairwise_lt_range (by simp) p hp
  have bound := List.mem_range.mp (full.mem_iff.mp (List.mem_flatMap.mpr
    ⟨p,hp,show p.second∈p.ends by simp [Pick.ends]⟩))
  apply List.mem_flatMap.mpr
  refine ⟨p.second,List.mem_range.mpr bound,List.mem_flatMap.mpr ⟨p.first,List.mem_range.mpr lt,
    List.mem_filter.mpr ⟨?_,valid p hp⟩⟩⟩
  cases p with | mk i k z => cases z <;> simp

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.at_pivot
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.dual_support
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.job_of_support
