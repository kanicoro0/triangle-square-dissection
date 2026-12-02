import PolygonDissection.EigenvalueField

/-!
# Polynomial evaluation bridge for the rational-angle field

Polynomial evaluation transfers a common matrix eigenvector to the
fraction-field obstruction.
-/

noncomputable section

open scoped Matrix BigOperators

namespace PolygonDissection.PolynomialEigenvalue
open SymmetricField

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem realMat_add (A B : Matrix ι ι ℚ) :
    realMat (A+B) = realMat A + realMat B := by
  ext i j
  simp [realMat]

theorem realMat_one :
    realMat (1 : Matrix ι ι ℚ) = 1 := by
  ext i j
  by_cases h : i = j <;> simp [realMat, Matrix.one_apply, h]

theorem realMat_pow (A : Matrix ι ι ℚ) (n : ℕ) :
    realMat (A^n) = realMat A ^ n := by
  induction n with
  | zero => simp only [pow_zero, realMat_one]
  | succ n ih => rw [pow_succ, realMat_mul, ih, pow_succ]

theorem pow_eigen (A : Matrix ι ι ℝ) (v : ι → ℝ) (c : ℝ)
    (h : A *ᵥ v = c • v) (n : ℕ) :
    (A^n) *ᵥ v = (c^n) • v := by
  induction n with
  | zero => simp only [pow_zero, Matrix.one_mulVec, one_smul]
  | succ n ih =>
    rw [pow_succ', ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, h,
      smul_smul, pow_succ]

/-- All rational polynomial evaluations of a symmetric matrix are symmetric. -/
theorem eval_symmetric (A : Matrix ι ι ℚ) (hA : Aᵀ = A)
    (p : Polynomial ℚ) : (Polynomial.aeval A p)ᵀ = Polynomial.aeval A p := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [map_add, Matrix.transpose_add, hp, hq]
  | monomial n a =>
    rw [Polynomial.aeval_monomial, ← Algebra.smul_def, Matrix.transpose_smul,
      Matrix.transpose_pow, hA]

/-- A common eigenvector for A is a common eigenvector for its whole
rational polynomial algebra, with the corresponding scalar evaluation. -/
theorem eval_eigen (A : Matrix ι ι ℚ) (v : ι → ℝ) (c : ℝ)
    (h : realMat A *ᵥ v = c • v) (p : Polynomial ℚ) :
    realMat (Polynomial.aeval A p) *ᵥ v = (Polynomial.aeval c p) • v := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [map_add, realMat_add, Matrix.add_mulVec, hp, hq, add_smul]
  | monomial n a =>
    simp only [Polynomial.aeval_monomial, ← Algebra.smul_def,
      realMat_smul, realMat_pow, Matrix.smul_mulVec_assoc, pow_eigen _ _ _ h]
    ext i
    simp [Pi.smul_apply, Algebra.smul_def, mul_assoc]

/-- Use the already integrated eigenvalue-fraction field without constructing
a polynomial ring homomorphism by hand. -/
def evalField (c : ℝ) : Subfield ℝ :=
  EigenvalueField.fractionField (Polynomial.aeval (R := ℚ) c).toRingHom

theorem generator_mem (c : ℝ) : c ∈ evalField c := by
  have h := EigenvalueField.mem_fractionField
    (Polynomial.aeval (R := ℚ) c).toRingHom (Polynomial.X : Polynomial ℚ)
  simpa [evalField] using h

theorem evalField_square (A : Matrix ι ι ℚ) (hA : Aᵀ = A)
    (v : ι → ℝ) (hv : v ≠ 0) (c : ℝ) (h : realMat A *ᵥ v = c • v)
    (x : ℝ) (hx : x ∈ evalField c) (q : ℚ) (hq : x^4 = (q : ℝ)) :
    ∃ t : ℚ, (t : ℝ) = x^2 :=
  EigenvalueField.fractionField_square
    (Polynomial.aeval (R := ℚ) c).toRingHom
    (Polynomial.aeval (R := ℚ) A).toRingHom
    (eval_symmetric A hA) v hv (eval_eigen A v c h) x hx q hq


/-- No Chebyshev polynomial API is needed to propagate cosine membership. -/
theorem cos_step (θ : ℝ) (n : ℕ) :
    Real.cos (((n+2 : ℕ) : ℝ)*θ) =
      2 * Real.cos θ * Real.cos (((n+1 : ℕ) : ℝ)*θ) -
      Real.cos ((n : ℝ)*θ) := by
  have h₁ : (((n+2 : ℕ) : ℝ)*θ) = (((n+1 : ℕ) : ℝ)*θ)+θ := by
    push_cast
    ring
  have h₂ : ((n : ℝ)*θ) = (((n+1 : ℕ) : ℝ)*θ)-θ := by
    push_cast
    ring
  rw [h₁, h₂, Real.cos_add, Real.cos_sub]
  ring

theorem cos_nat_mem (K : Subfield ℝ) (θ : ℝ) (hc : Real.cos θ ∈ K)
    (n : ℕ) : Real.cos ((n : ℝ)*θ) ∈ K := by
  have htwo : (2 : ℝ) ∈ K := by
    simpa only [one_add_one_eq_two] using K.add_mem K.one_mem K.one_mem
  have aux (j : ℕ) : Real.cos ((j : ℝ)*θ) ∈ K ∧
      Real.cos (((j+1 : ℕ) : ℝ)*θ) ∈ K := by
    induction j with
    | zero => simpa using And.intro K.one_mem hc
    | succ j ih =>
      refine ⟨ih.2, ?_⟩
      change Real.cos (((j+2 : ℕ) : ℝ)*θ) ∈ K
      rw [cos_step]
      exact K.sub_mem (K.mul_mem (K.mul_mem htwo hc) ih.2) ih.1
  exact (aux n).1

theorem evalField_cos_nat (θ : ℝ) (n : ℕ) :
    Real.cos ((n : ℝ)*θ) ∈ evalField (Real.cos θ) :=
  cos_nat_mem _ θ (generator_mem _) n

end PolygonDissection.PolynomialEigenvalue
