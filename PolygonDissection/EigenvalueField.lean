import PolygonDissection.SymmetricField

/-!
# Eigenvalue fractions

Draft against Mathlib v4.19.0; not kernel checked.
Separates the field-generation step from polynomial evaluation and the
construction of a particular trigonometric eigenvector.
-/

noncomputable section

open scoped Matrix

namespace PolygonDissection.EigenvalueField

variable {R : Type*} [Ring R]

/-- Values of fractions of elements of a ring under a real-valued
ring homomorphism. The denominator is required to have nonzero value,
not to be invertible in the source ring. -/
def fractionField (f : R →+* ℝ) : Subfield ℝ where
  carrier := {x | ∃ a b : R, f b ≠ 0 ∧ x * f b = f a}
  zero_mem' := ⟨0, 1, by simp, by simp⟩
  one_mem' := ⟨1, 1, by simp, by simp⟩
  add_mem' := by
    rintro x y ⟨a,b,hb,hx⟩ ⟨c,d,hd,hy⟩
    refine ⟨a*d+c*b, b*d, ?_, ?_⟩
    · rw [map_mul]
      exact mul_ne_zero hb hd
    · simp only [map_mul, map_add]
      rw [← hx, ← hy]
      ring
  neg_mem' := by
    rintro x ⟨a,b,hb,hx⟩
    refine ⟨-a,b,hb,?_⟩
    rw [map_neg, neg_mul, hx]
  mul_mem' := by
    rintro x y ⟨a,b,hb,hx⟩ ⟨c,d,hd,hy⟩
    refine ⟨a*c,b*d,?_,?_⟩
    · rw [map_mul]
      exact mul_ne_zero hb hd
    · simp only [map_mul]
      rw [← hx, ← hy]
      ring
  inv_mem' := by
    rintro x ⟨a,b,hb,hx⟩
    by_cases hz : x = 0
    · subst x
      exact ⟨0,1,by simp,by simp⟩
    · have ha : f a ≠ 0 := by
        rw [← hx]
        exact mul_ne_zero hz hb
      refine ⟨b,a,ha,?_⟩
      rw [← hx, ← mul_assoc, inv_mul_cancel₀ hz, one_mul]

theorem mem_fractionField (f : R →+* ℝ) (a : R) :
    f a ∈ fractionField f :=
  ⟨a,1,by simp,by simp⟩

/-- The fraction field is the smallest real subfield containing the
values of the homomorphism. -/
theorem fractionField_le (f : R →+* ℝ) (K : Subfield ℝ)
    (h : ∀ a : R, f a ∈ K) : fractionField f ≤ K := by
  intro x hx
  change ∃ a b : R, f b ≠ 0 ∧ x * f b = f a at hx
  obtain ⟨a,b,hb,he⟩ := hx
  have hx' : x = f a / f b := (eq_div_iff hb).2 he
  rw [hx']
  exact K.div_mem (h a) (h b)

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The field obstruction needs only a representation of a commutative
ring by symmetric rational matrices with a common real eigenvector.
No polynomial-specific facts are used in this theorem. -/
theorem fractionField_square {S : Type*} [CommRing S]
    (f : S →+* ℝ) (M : S →+* Matrix ι ι ℚ)
    (hsym : ∀ a : S, (M a)ᵀ = M a)
    (v : ι → ℝ) (hv : v ≠ 0)
    (heig : ∀ a : S, SymmetricField.realMat (M a) *ᵥ v = f a • v)
    (x : ℝ) (hx : x ∈ fractionField f)
    (q : ℚ) (hq : x^4 = (q : ℝ)) :
    ∃ t : ℚ, (t : ℝ) = x^2 := by
  change ∃ a b : S, f b ≠ 0 ∧ x * f b = f a at hx
  obtain ⟨a,b,hb,hab⟩ := hx
  have hc : M a * M b = M b * M a := by
    rw [← map_mul, ← map_mul, mul_comm a b]
  have ha' : SymmetricField.realMat (M a) *ᵥ v = (x * f b) • v := by
    rw [heig, hab]
  exact SymmetricField.eigenquotient_square
    (M a) (M b) (hsym a) (hsym b) hc x (f b) hb q hq v hv ha' (heig b)

end PolygonDissection.EigenvalueField
