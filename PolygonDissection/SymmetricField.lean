import PolygonDissection.ScalarDescent

/-! A fourth-power obstruction for rational symmetric matrices.
Kernel checked against mathlib v4.19.0. -/

noncomputable section

open scoped Matrix BigOperators

namespace PolygonDissection.SymmetricField

variable {ι : Type*} [Fintype ι]

def realMat (A : Matrix ι ι ℚ) : Matrix ι ι ℝ :=
  A.map (algebraMap ℚ ℝ)

def realVec (v : ι → ℚ) : ι → ℝ := fun i => (v i : ℝ)

theorem realMat_mul (A B : Matrix ι ι ℚ) :
    realMat (A*B) = realMat A * realMat B := by
  exact Matrix.map_mul

theorem realMat_sub (A B : Matrix ι ι ℚ) :
    realMat (A-B) = realMat A - realMat B := by
  ext i j
  simp [realMat]

theorem realMat_smul (q : ℚ) (A : Matrix ι ι ℚ) :
    realMat (q • A) = (q : ℝ) • realMat A := by
  ext i j
  simp [realMat, Matrix.smul_apply, smul_eq_mul]

theorem realMat_symmetric (A : Matrix ι ι ℚ) (h : Aᵀ = A) :
    (realMat A)ᵀ = realMat A := by
  ext i j
  exact congrArg (fun B : Matrix ι ι ℚ => ((B i j : ℚ) : ℝ)) h

theorem realMat_mulVec (A : Matrix ι ι ℚ) (w : ι → ℚ) :
    realMat A *ᵥ realVec w = realVec (A *ᵥ w) := by
  funext i
  symm
  exact RingHom.map_mulVec (algebraMap ℚ ℝ) A w i

theorem realVec_dot (u v : ι → ℚ) :
    realVec u ⬝ᵥ realVec v = ((u ⬝ᵥ v : ℚ) : ℝ) := by
  simp [dotProduct, realVec, map_sum]

theorem dot_nonneg (u : ι → ℝ) : 0 ≤ u ⬝ᵥ u := by
  exact Finset.sum_nonneg (fun i _ => mul_self_nonneg (u i))

theorem dot_positive (u : ι → ℝ) (hu : u ≠ 0) : 0 < u ⬝ᵥ u :=
  lt_of_le_of_ne (dot_nonneg u) (Ne.symm (fun h => hu (dotProduct_self_eq_zero.mp h)))

theorem symmetric_dot (A : Matrix ι ι ℝ) (hA : Aᵀ = A)
    (u v : ι → ℝ) : u ⬝ᵥ (A *ᵥ v) = (A *ᵥ u) ⬝ᵥ v := by
  rw [Matrix.dotProduct_mulVec]
  have h : u ᵥ* A = A *ᵥ u := by
    calc
      u ᵥ* A = u ᵥ* Aᵀ := congrArg (fun B => u ᵥ* B) hA.symm
      _ = A *ᵥ u := Matrix.vecMul_transpose A u
  rw [h]

/-- Write the square and fourth iterate explicitly, avoiding power APIs. -/
def sqAct {F : Type*} [Field F] (A : Matrix ι ι F) (v : ι → F) : ι → F :=
  A *ᵥ (A *ᵥ v)

theorem dot_sqAct (A : Matrix ι ι ℝ) (hA : Aᵀ = A) (u : ι → ℝ) :
    u ⬝ᵥ sqAct A u = (A *ᵥ u) ⬝ᵥ (A *ᵥ u) := by
  exact symmetric_dot A hA u (A *ᵥ u)

theorem sqAct_sub (A : Matrix ι ι ℝ) (u v : ι → ℝ) :
    sqAct A (u-v) = sqAct A u - sqAct A v := by
  simp [sqAct, Matrix.mulVec_sub]

theorem sqAct_smul (A : Matrix ι ι ℝ) (r : ℝ) (u : ι → ℝ) :
    sqAct A (r • u) = r • sqAct A u := by
  simp [sqAct, Matrix.mulVec_smul]

theorem sqAct_commute (A B : Matrix ι ι ℝ) (hc : A*B = B*A) (u : ι → ℝ) :
    sqAct A (sqAct B u) = sqAct B (sqAct A u) := by
  have h (v : ι → ℝ) : A *ᵥ (B *ᵥ v) = B *ᵥ (A *ᵥ v) := by
    rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hc]
  unfold sqAct
  calc
    A *ᵥ (A *ᵥ (B *ᵥ (B *ᵥ u))) =
        A *ᵥ (B *ᵥ (A *ᵥ (B *ᵥ u))) := by rw [h (B *ᵥ u)]
    _ = B *ᵥ (A *ᵥ (A *ᵥ (B *ᵥ u))) := h (A *ᵥ (B *ᵥ u))
    _ = B *ᵥ (A *ᵥ (B *ᵥ (A *ᵥ u))) := by rw [h u]
    _ = B *ᵥ (B *ᵥ (A *ᵥ (A *ᵥ u))) := by rw [h (A *ᵥ u)]

/-- Positivity removes the positive factor of the fourth-power identity.
Only real dot products, symmetry and commuting actions are used. -/
theorem square_relation (A B : Matrix ι ι ℝ) (hA : Aᵀ=A) (hB : Bᵀ=B)
    (hc : A*B=B*A) (r : ℝ) (hr : 0 < r) (w : ι → ℝ)
    (hw : sqAct A (sqAct A w) = (r*r) • sqAct B (sqAct B w)) :
    sqAct A w = r • sqAct B w := by
  let y := sqAct A w - r • sqAct B w
  have hy : sqAct A y + r • sqAct B y = 0 := by
    simp only [y, sqAct_sub, sqAct_smul, sqAct_commute A B hc w, hw]
    funext i
    simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul]
    ring
  have he := congrArg (fun z : ι → ℝ => y ⬝ᵥ z) hy
  dsimp only at he
  rw [dotProduct_add, dotProduct_smul, dot_sqAct A hA y, dot_sqAct B hB y,
      dotProduct_zero, smul_eq_mul] at he
  have hAn := dot_nonneg (A *ᵥ y)
  have hBn := dot_nonneg (B *ᵥ y)
  have hAp : (A *ᵥ y) ⬝ᵥ (A *ᵥ y) = 0 := by
    linarith [mul_nonneg (le_of_lt hr) hBn]
  have hBp : r * ((B *ᵥ y) ⬝ᵥ (B *ᵥ y)) = 0 := by linarith
  have hAz : A *ᵥ y = 0 := dotProduct_self_eq_zero.mp hAp
  have hBz : B *ᵥ y = 0 :=
    dotProduct_self_eq_zero.mp ((mul_eq_zero.mp hBp).resolve_left (ne_of_gt hr))
  have hyy : y ⬝ᵥ y = 0 := by
    calc
      y ⬝ᵥ y = y ⬝ᵥ (sqAct A w - r • sqAct B w) := rfl
      _ = 0 := by
        rw [dotProduct_sub, dotProduct_smul]
        simp only [sqAct, symmetric_dot A hA y (A *ᵥ w),
          symmetric_dot B hB y (B *ᵥ w), hAz, hBz, zero_dotProduct, smul_zero, sub_zero]
  exact sub_eq_zero.mp (dotProduct_self_eq_zero.mp hyy)

def fourthConstraint (A B : Matrix ι ι ℚ) (q : ℚ) : Matrix ι ι ℚ :=
  (A*A)*(A*A) - q • ((B*B)*(B*B))

/-- Rational descent of a nonzero kernel witness, via the previously drafted
scalar descent theorem. -/
theorem rational_kernel_witness (H N : Matrix ι ι ℚ) (v : ι → ℝ)
    (hh : realMat H *ᵥ v = 0) (hn : realMat N *ᵥ v ≠ 0) :
    ∃ w : ι → ℚ, H *ᵥ w = 0 ∧ N *ᵥ w ≠ 0 := by
  have hh' : ∀ j, (∑ i, H j i • v i) = 0 := by
    intro j
    have h := congrFun hh j
    simpa [Matrix.mulVec, dotProduct, realMat, Algebra.smul_def] using h
  have hn' : ∃ j, (∑ i, N j i • v i) ≠ 0 := by
    by_contra! h
    apply hn
    funext j
    simpa [Matrix.mulVec, dotProduct, realMat, Algebra.smul_def] using h j
  obtain ⟨w,hw,j,hj⟩ := ScalarDescent.kernel_noninclusion H N v hh' hn'
  refine ⟨w, ?_, ?_⟩
  · funext i
    exact hw i
  · intro he
    exact hj (congrFun he j)

/-- Core number-field obstruction: if a rational symmetric matrix pencil
has a real fourth-power kernel witness not killed by B, the positive
square root of q is rational. -/
theorem rational_square_of_fourth_kernel (A B : Matrix ι ι ℚ)
    (hA : Aᵀ=A) (hB : Bᵀ=B) (hc : A*B=B*A)
    (q : ℚ) (r : ℝ) (hr : 0 < r) (hq : r*r = (q : ℝ))
    (v : ι → ℝ) (hv : realMat (fourthConstraint A B q) *ᵥ v = 0)
    (hn : realMat B *ᵥ v ≠ 0) :
    ∃ t : ℚ, (t : ℝ) = r := by
  obtain ⟨w,hw,hwn⟩ := rational_kernel_witness (fourthConstraint A B q) B v hv hn
  have hwr := realMat_mulVec (fourthConstraint A B q) w
  rw [hw] at hwr
  have hwr0 : realMat (fourthConstraint A B q) *ᵥ realVec w = 0 := by
    have hz : realVec (0 : ι → ℚ) = 0 := by ext i; simp [realVec]
    exact hwr.trans hz
  have h4 : sqAct (realMat A) (sqAct (realMat A) (realVec w)) =
      (r*r) • sqAct (realMat B) (sqAct (realMat B) (realVec w)) := by
    rw [fourthConstraint, realMat_sub, realMat_smul] at hwr0
    simp only [realMat_mul, Matrix.sub_mulVec, Matrix.smul_mulVec_assoc,
      ← Matrix.mulVec_mulVec] at hwr0
    simpa [sqAct, hq] using sub_eq_zero.mp hwr0
  have hc' : realMat A * realMat B = realMat B * realMat A := by
    rw [← realMat_mul, ← realMat_mul, hc]
  have he := square_relation (realMat A) (realMat B)
    (realMat_symmetric A hA) (realMat_symmetric B hB) hc' r hr (realVec w) h4
  have hd := congrArg (fun z : ι → ℝ => realVec w ⬝ᵥ z) he
  dsimp only at hd
  rw [dot_sqAct _ (realMat_symmetric A hA), dotProduct_smul,
      dot_sqAct _ (realMat_symmetric B hB), realMat_mulVec, realMat_mulVec,
      realVec_dot, realVec_dot, smul_eq_mul] at hd
  have hden : (B *ᵥ w) ⬝ᵥ (B *ᵥ w) ≠ 0 := by
    intro hz
    exact hwn (dotProduct_self_eq_zero.mp hz)
  refine ⟨((A *ᵥ w) ⬝ᵥ (A *ᵥ w))/((B *ᵥ w) ⬝ᵥ (B *ᵥ w)), ?_⟩
  push_cast
  have hdenR : (((B *ᵥ w) ⬝ᵥ (B *ᵥ w) : ℚ) : ℝ) ≠ 0 := by exact_mod_cast hden
  apply (div_eq_iff hdenR).2
  exact hd

theorem sqAct_eigen (A : Matrix ι ι ℝ) (v : ι → ℝ) (x : ℝ)
    (h : A *ᵥ v = x • v) : sqAct A v = (x*x) • v := by
  unfold sqAct
  rw [h, Matrix.mulVec_smul, h, smul_smul]

theorem fourthAct_eigen (A : Matrix ι ι ℝ) (v : ι → ℝ) (x : ℝ)
    (h : A *ᵥ v = x • v) : sqAct A (sqAct A v) = ((x*x)*(x*x)) • v := by
  rw [sqAct_eigen A v x h, sqAct_smul, sqAct_eigen A v x h, smul_smul]

/-- For a common eigenvector of a rational symmetric commuting pair,
a fourth power of the quotient of the eigenvalues being rational forces
the square of the quotient to be rational. The denominator eigenvalue
must not vanish. -/
theorem eigenquotient_square (A B : Matrix ι ι ℚ)
    (hA : Aᵀ=A) (hB : Bᵀ=B) (hc : A*B=B*A)
    (x μ : ℝ) (hμ : μ ≠ 0) (q : ℚ) (hq : x^4 = (q : ℝ))
    (v : ι → ℝ) (hv : v ≠ 0)
    (ha : realMat A *ᵥ v = (x*μ) • v)
    (hb : realMat B *ᵥ v = μ • v) :
    ∃ t : ℚ, (t : ℝ) = x^2 := by
  by_cases hx : x=0
  · exact ⟨0, by simp [hx]⟩
  have hN : realMat B *ᵥ v ≠ 0 := by
    rw [hb]
    intro hz
    apply hv
    funext i
    have hi := congrFun hz i
    change μ * v i = 0 at hi
    exact (mul_eq_zero.mp hi).resolve_left hμ
  have h4 : realMat (fourthConstraint A B q) *ᵥ v = 0 := by
    rw [fourthConstraint, realMat_sub, realMat_smul]
    simp only [realMat_mul, Matrix.sub_mulVec, Matrix.smul_mulVec_assoc,
      ← Matrix.mulVec_mulVec]
    change sqAct (realMat A) (sqAct (realMat A) v) -
      (q : ℝ) • sqAct (realMat B) (sqAct (realMat B) v) = 0
    rw [fourthAct_eigen _ _ _ ha, fourthAct_eigen _ _ _ hb, smul_smul]
    have hprod : ((x*μ)*(x*μ))*((x*μ)*(x*μ)) =
        (q : ℝ)*((μ*μ)*(μ*μ)) := by
      rw [← hq]
      ring
    rw [hprod, sub_self]
  have hrq : x^2*x^2 = (q : ℝ) := by
    calc
      x^2*x^2 = x^4 := by ring
      _ = (q : ℝ) := hq
  exact rational_square_of_fourth_kernel A B hA hB hc q (x^2)
    (by positivity) hrq v h4 hN

end PolygonDissection.SymmetricField
