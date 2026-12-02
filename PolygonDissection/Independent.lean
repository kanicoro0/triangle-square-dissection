import Mathlib
import PolygonDissection.ModelCertificate

set_option warningAsError true

namespace PolygonDissection.Independent

/-- The rational interval used by the independent SMT relaxation contains the
positive equiareal triangle side. No floating point constant is used. -/
theorem side_interval (a : ℝ) (ha : 0 < a) (heq : 3*a^4=16) :
    (1519671:ℝ)/1000000 < a ∧ a < (1519672:ℝ)/1000000 := by
  constructor
  · by_contra h
    have hle : a ≤ (1519671:ℝ)/1000000 := le_of_not_gt h
    have hp := pow_le_pow_left₀ (le_of_lt ha) hle 4
    norm_num at hp
    nlinarith
  · by_contra h
    have hle : (1519672:ℝ)/1000000 ≤ a := le_of_not_gt h
    have hp := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1519672/1000000) hle 4
    norm_num at hp
    nlinarith

/-- The decreasing-rank encoding used for boundary circuits cannot give one
label to disconnected vertices. This is independent of a particular solver. -/
theorem ranked_reaches_label {α : Type*} (R : α → α → Prop)
    (label : α → α) (distance : α → ℕ)
    (step : ∀ v, v ≠ label v → ∃ w, R v w ∧ label w=label v ∧ distance w<distance v)
    (v : α) : Relation.ReflTransGen R v (label v) := by
  have aux : ∀ n, ∀ v, distance v=n → Relation.ReflTransGen R v (label v) := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro v hv
      by_cases he : v=label v
      · rw [← he]
      · obtain ⟨w,hw,hl,hd⟩ := step v he
        have path := ih (distance w) (by omega) w rfl
        rw [hl] at path
        exact (Relation.ReflTransGen.single hw).trans path
  exact aux (distance v) v rfl

theorem labels_constant_on_reachable {α : Type*} {R : α → α → Prop}
    (label : α → α) (edge : ∀ a b, R a b → label a=label b)
    {a b : α} (path : Relation.ReflTransGen R a b) : label a=label b := by
  induction path with
  | refl => rfl
  | tail h hbc ih => exact ih.trans (edge _ _ hbc)

theorem ranked_same_label_iff_connected {α : Type*} (R : α → α → Prop)
    (symmetric : Symmetric R) (label : α → α) (distance : α → ℕ)
    (edge : ∀ a b, R a b → label a=label b)
    (step : ∀ v, v ≠ label v → ∃ w, R v w ∧ label w=label v ∧ distance w<distance v)
    (a b : α) : label a=label b ↔ Relation.ReflTransGen R a b := by
  constructor
  · intro h
    have pa := ranked_reaches_label R label distance step a
    have pb := ranked_reaches_label R label distance step b
    rw [← h] at pb
    exact pa.trans (Relation.ReflTransGen.symmetric symmetric pb)
  · exact labels_constant_on_reachable label edge

/-- Integer ranks, as used in the SMT encoding, reduce to the natural-rank
theorem once their explicit nonnegativity constraints are discharged. -/
theorem ranked_int_reaches_label {α : Type*} (R : α → α → Prop)
    (label : α → α) (distance : α → ℤ) (nonneg : ∀ v, 0 ≤ distance v)
    (step : ∀ v, v ≠ label v → ∃ w, R v w ∧ label w=label v ∧ distance w<distance v)
    (v : α) : Relation.ReflTransGen R v (label v) := by
  apply ranked_reaches_label R label (fun w => (distance w).toNat) ?_ v
  intro w hw
  obtain ⟨u,he,hl,hd⟩ := step w hw
  refine ⟨u,he,hl,?_⟩
  have hm : 0 < distance w := lt_of_le_of_lt (nonneg u) hd
  exact (Int.toNat_lt_toNat hm).mpr hd

/-- Translation of a direction origin and its offsets preserves every signed
direction equation. Applies in particular to the ring ZMod 24. -/
theorem phase_translation_iff {R : Type*} [CommRing R]
    (x y a b u v s c : R) :
    ((y-v)+(b+v)=s*((x-u)+(a+u))+c) ↔ (y+b=s*(x+a)+c) := by
  have hx : (x-u)+(a+u)=x+a := by ring
  have hy : (y-v)+(b+v)=y+b := by ring
  rw [hx,hy]

/-- A sorted signature equality checked in a concrete model certificate is
an equality of linear expressions for every valuation, not a numerical test. -/
theorem signature_sum_sound {R : Type*} [AddCommMonoid R]
    (p q : List Nat) (x : Nat → R)
    (h : ModelCertificate.sorted p=ModelCertificate.sorted q) :
    (p.map x).sum=(q.map x).sum := by
  have hp := (ModelCertificate.sorted_perm p).symm
  rw [h] at hp
  exact ((hp.trans (ModelCertificate.sorted_perm q)).map x).sum_eq

theorem renamed_length_sum_sound {R : Type*} [AddCommMonoid R]
    (p q : List Nat) (rename : Nat → Nat) (x : Nat → R)
    (h : ModelCertificate.sorted (p.map rename)=ModelCertificate.sorted q) :
    (p.map (fun i => x (rename i))).sum=(q.map x).sum := by
  simpa only [List.map_map,Function.comp_apply] using signature_sum_sound (p.map rename) q x h

/-- A linear row-combination identity for a Farkas certificate. -/
theorem weighted_equations {m n : ℕ} (A : Fin m → Fin n → ℝ)
    (rhs w : Fin m → ℝ) (x : Fin n → ℝ)
    (eqs : ∀ i, ∑ j, A i j*x j=rhs i) :
    (∑ j, (∑ i, w i*A i j)*x j) = ∑ i, w i*rhs i := by
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [← eqs i, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  ring

/-- Checked strict Farkas certificates rule out strictly positive lengths.
The certificate hypotheses are concrete sums, suitable for exact evaluation. -/
theorem strict_farkas_refutation {m n : ℕ} (A : Fin m → Fin n → ℝ)
    (rhs w : Fin m → ℝ)
    (columns : ∀ j, 0 ≤ ∑ i, w i*A i j)
    (strictColumn : ∃ j, 0 < ∑ i, w i*A i j)
    (nonpositive : ∑ i, w i*rhs i ≤ 0) :
    ¬ ∃ x : Fin n → ℝ, (∀ j, 0 < x j) ∧ (∀ i, ∑ j, A i j*x j=rhs i) := by
  rintro ⟨x,hx,heq⟩
  have positive : 0 < ∑ j, (∑ i, w i*A i j)*x j := by
    apply Finset.sum_pos'
    · intro j hj
      exact mul_nonneg (columns j) (le_of_lt (hx j))
    · obtain ⟨j,hj⟩ := strictColumn
      exact ⟨j, Finset.mem_univ _, mul_pos hj (hx j)⟩
  rw [weighted_equations A rhs w x heq] at positive
  linarith

/-- A zero column combination with a nonzero right side is an exact
inconsistency certificate, requiring no positivity assumption. -/
theorem linear_inconsistency {m n : ℕ} (A : Fin m → Fin n → ℝ)
    (rhs w : Fin m → ℝ)
    (columns : ∀ j, ∑ i, w i*A i j=0)
    (nonzero : ∑ i, w i*rhs i ≠ 0) :
    ¬ ∃ x : Fin n → ℝ, ∀ i, ∑ j, A i j*x j=rhs i := by
  rintro ⟨x,heq⟩
  have h := weighted_equations A rhs w x heq
  simp only [columns,zero_mul,Finset.sum_const_zero] at h
  exact nonzero h.symm

end PolygonDissection.Independent
