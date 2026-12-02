import PolygonDissection.ExteriorCutConnected
import PolygonDissection.ExteriorBlockPhase

namespace PolygonDissection.ExteriorPortWords.Search
open ExteriorBlockPhase

/-- Full directed chord angles in units of π, including the endpoint
reversal and integer winding. Offsets are attached to the actual leaves. -/
structure PathRead (m : Model) (ps : List Pick) (x : Nat → ℝ) (δ : ℝ) where
  offset : Nat → ℚ
  sameSide : ∀ p ∈ ps, event m .half p=true → offset p.first = offset p.second
  path : ∀ p ∈ ps, ∃ (s : Bool) (n k : ℤ),
    (m.leaves[p.first]!.group < 2 → m.leaves[p.first]!.group = m.leaves[p.second]!.group →
      s = !p.reverse) ∧
    x m.leaves[p.second]!.group + offset p.second + (if p.reverse then 1 else 0) =
      Signed s (x m.leaves[p.first]!.group + offset p.first) + (n:ℝ)*δ + 2*(k:ℝ)

private theorem rowOffset (u v δ : ℝ) (a b : ℚ) (s z : Bool) (n k : ℤ)
    (h : v+b+(if z then 1 else 0) = Signed s (u+a)+(n:ℝ)*δ+2*(k:ℝ)) :
    ∃ q : ℚ, v=Signed s u+(n:ℝ)*δ+q := by
  refine ⟨(if s then -a else a)-b-(if z then 1 else 0)+2*(k:ℚ),?_⟩
  cases s <;> cases z <;> simp [Signed] at h ⊢ <;> push_cast <;> linarith

/-- The complementary finite tests and one real path equation per pair
supply the phase hypotheses of the area exit. No point-pair choice or
component is allowed to change between tests. -/
theorem path_phases {m ps x δ} (h : PathRead m ps x δ) (hg : 0<m.groups)
    (bounds : ∀ p ∈ ps, m.leaves[p.first]!.group<m.groups ∧ m.leaves[p.second]!.group<m.groups)
    (events : ∀ b ∈ bansFor m, ∃ p ∈ ps, event m b p=true) :
    (∀ u v : Fin m.groups, blockEdge m ps u v → ∃ (s : Bool) (n : ℤ) (q : ℚ),
      x v.val = Signed s (x u.val)+(n:ℝ)*δ+q) ∧
    (∃ n k : ℤ, (n:ℝ)*δ=2*(k:ℝ)+1) ∧
    (∃ (g : Fin m.groups) (n : ℤ) (q : ℚ), x g.val= -x g.val+(n:ℝ)*δ+q) ∧
    ∀ u v, Relation.EqvGen (blockEdge m ps) u v := by
  refine ⟨?_,?_,?_,matching_connected hg bounds events⟩
  · rintro u v ⟨p,hp,e,d⟩
    obtain ⟨s,n,k,_,hr⟩ := h.path p hp
    exact ⟨s,n,by rw [← e,← d]; exact rowOffset _ _ _ _ _ _ _ _ _ hr⟩
  · obtain ⟨p,hp,hit⟩ := events .half (by simp [bansFor])
    have off := h.sameSide p hp hit
    simp only [event,Bool.and_eq_true,decide_eq_true_eq] at hit
    obtain ⟨⟨⟨e,d⟩,_⟩,rev⟩ := hit
    obtain ⟨s,n,k,sg,hr⟩ := h.path p hp
    have eq := sg (by omega) (e.trans d.symm)
    rw [eq,rev,e,d,off] at hr
    refine ⟨n,-k,?_⟩
    simp [Signed] at hr
    push_cast
    linarith
  · obtain ⟨p,hp,hit⟩ := events .anchor (by simp [bansFor])
    simp only [event,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at hit
    obtain ⟨⟨lt,same⟩,rev⟩ := hit
    obtain ⟨s,n,k,sg,hr⟩ := h.path p hp
    obtain ⟨q,eq⟩ := rowOffset _ _ _ _ _ _ _ _ _ hr
    refine ⟨⟨_,(bounds p hp).2⟩,n,q,?_⟩
    rw [sg lt same, same, rev] at eq
    simpa [Signed] using eq

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.path_phases
