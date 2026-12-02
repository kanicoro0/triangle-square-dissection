import PolygonDissection.PolynomialEigenvalue
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-!
# Rational-angle field via a finite cyclic shift

The standard additive character takes care of
periodicity; the two rational shift matrices have no endpoint cases.
The final theorem below supplies the fourth-power obstruction for the
field of one cosine. Common-denominator and geometric interfaces remain
separate obligations.
-/

noncomputable section
open scoped Matrix BigOperators

namespace PolygonDissection.CyclicAngleField
open SymmetricField PolynomialEigenvalue

variable (m : ℕ) [NeZero m]

def stepMatrix (k : ZMod m) : Matrix (ZMod m) (ZMod m) ℚ :=
  fun i j => if j = i + k then 1 else 0

theorem transpose_step (k : ZMod m) :
    (stepMatrix m k)ᵀ = stepMatrix m (-k) := by
  ext i j
  have h : i = j + k ↔ j = i + (-k) := by
    constructor
    · intro h
      rw [h]
      abel
    · intro h
      rw [h]
      abel
  simp only [Matrix.transpose_apply, stepMatrix, h]

theorem real_step_apply (k i j : ZMod m) :
    realMat (stepMatrix m k) i j = if j = i + k then 1 else 0 := by
  by_cases h : j = i+k <;> simp [realMat, stepMatrix, h]

theorem step_action (k : ZMod m) (v : ZMod m → ℝ) (i : ZMod m) :
    (realMat (stepMatrix m k) *ᵥ v) i = v (i+k) := by
  classical
  simp [Matrix.mulVec, dotProduct, real_step_apply, ite_mul,
    Finset.sum_ite_eq']

def averageShift : Matrix (ZMod m) (ZMod m) ℚ :=
  (1/2 : ℚ) • (stepMatrix m 1 + stepMatrix m (-1))

theorem average_symmetric :
    (averageShift m)ᵀ = averageShift m := by
  rw [averageShift, Matrix.transpose_smul, Matrix.transpose_add,
    transpose_step, transpose_step, neg_neg, add_comm]

theorem average_action (v : ZMod m → ℝ) (i : ZMod m) :
    (realMat (averageShift m) *ᵥ v) i = (v (i+1) + v (i+(-1)))/2 := by
  rw [averageShift, realMat_smul, realMat_add, Matrix.smul_mulVec_assoc,
    Matrix.add_mulVec]
  simp only [Pi.smul_apply, Pi.add_apply, step_action, smul_eq_mul]
  norm_num
  <;> ring

def angle : ℝ := 2 * Real.pi / m

def characterVector : ZMod m → ℝ :=
  fun i => (ZMod.stdAddChar i).re

theorem characterVector_ne_zero : characterVector m ≠ 0 := by
  intro h
  have h0 := congrFun h (0 : ZMod m)
  simpa [characterVector, AddChar.map_zero_eq_one] using h0

theorem character_int (j : ℤ) :
    ZMod.stdAddChar (j : ZMod m) =
      (Real.cos ((j : ℝ)*angle m) : ℂ) +
      (Real.sin ((j : ℝ)*angle m) : ℂ) * Complex.I := by
  rw [ZMod.stdAddChar_coe]
  have h : (2 * (Real.pi : ℂ) * Complex.I * (j : ℂ) / (m : ℂ)) =
      (((j : ℝ)*angle m : ℝ) : ℂ) * Complex.I := by
    unfold angle
    push_cast
    ring
  rw [h, Complex.exp_mul_I, Complex.ofReal_cos, Complex.ofReal_sin]

theorem character_recurrence (i : ZMod m) :
    characterVector m (i+1) + characterVector m (i+(-1)) =
      2 * Real.cos (angle m) * characterVector m i := by
  have hp : ZMod.stdAddChar (1 : ZMod m) =
      (Real.cos (angle m) : ℂ) + (Real.sin (angle m) : ℂ) * Complex.I := by
    simpa using character_int m 1
  have hn : ZMod.stdAddChar (-1 : ZMod m) =
      (Real.cos (angle m) : ℂ) - (Real.sin (angle m) : ℂ) * Complex.I := by
    simpa [sub_eq_add_neg] using character_int m (-1)
  unfold characterVector
  rw [AddChar.map_add_eq_mul, AddChar.map_add_eq_mul, hp, hn]
  simp [Complex.mul_re, Complex.add_re, Complex.sub_re,
    Complex.mul_im, Complex.add_im, Complex.sub_im]
  <;> rw [← Complex.ofReal_cos,Complex.ofReal_re] <;> ring

theorem cyclic_eigen :
    realMat (averageShift m) *ᵥ characterVector m =
      Real.cos (angle m) • characterVector m := by
  funext i
  rw [average_action, character_recurrence]
  simp only [Pi.smul_apply, smul_eq_mul]
  ring

theorem cyclic_field_square (x : ℝ)
    (hx : x ∈ evalField (Real.cos (angle m))) (q : ℚ)
    (hq : x^4 = (q : ℝ)) : ∃ t : ℚ, (t : ℝ) = x^2 :=
  evalField_square (averageShift m) (average_symmetric m)
    (characterVector m) (characterVector_ne_zero m)
    (Real.cos (angle m)) (cyclic_eigen m) x hx q hq


theorem cos_int_mem (K : Subfield ℝ) (θ : ℝ) (hc : Real.cos θ ∈ K)
    (z : ℤ) : Real.cos ((z : ℝ)*θ) ∈ K := by
  cases z with
  | ofNat n => simpa using cos_nat_mem K θ hc n
  | negSucc n =>
    have h : ((Int.negSucc n : ℤ) : ℝ)*θ = -(((n+1 : ℕ) : ℝ)*θ) := by
      push_cast
      ring
    rw [h, Real.cos_neg]
    exact cos_nat_mem K θ hc (n+1)

theorem grid_cos_mem (z : ℤ) :
    Real.cos ((z : ℝ)*angle m) ∈ evalField (Real.cos (angle m)) :=
  cos_int_mem _ _ (generator_mem _) z

theorem grid_sin_mem (z k : ℤ) (hk : (k : ℝ)*angle m = Real.pi/2) :
    Real.sin ((z : ℝ)*angle m) ∈ evalField (Real.cos (angle m)) := by
  rw [← Real.cos_sub_pi_div_two, ← hk, ← sub_mul, ← Int.cast_sub]
  exact grid_cos_mem m (z-k)

theorem sqrt_three_mem (k : ℤ) (hk : (k : ℝ)*angle m = Real.pi/6) :
    Real.sqrt 3 ∈ evalField (Real.cos (angle m)) := by
  let K := evalField (Real.cos (angle m))
  have h := grid_cos_mem m k
  rw [hk, Real.cos_pi_div_six] at h
  have h2 : (2 : ℝ) ∈ K := by simpa only [one_add_one_eq_two] using K.add_mem K.one_mem K.one_mem
  have he : (2 : ℝ)*(Real.sqrt 3/2) = Real.sqrt 3 := by ring
  rw [← he]
  exact K.mul_mem h2 h

/-- The equiareal triangle side is excluded using only its fourth-power
equation and the irrationality of the square root of three. -/
theorem side_not_mem (a : ℝ) (ha : 0 < a) (h4 : 3*a^4=16) :
    a ∉ evalField (Real.cos (angle m)) := by
  intro h
  have hq : a^4 = ((16/3 : ℚ) : ℝ) := by norm_num <;> linarith
  obtain ⟨t,ht⟩ := cyclic_field_square m a h (16/3) hq
  have htpos : 0 < (t : ℝ) := by rw [ht]; positivity
  have hsq : 3*(t : ℝ)^2 = 16 := by
    rw [ht]
    calc
      3*(a^2)^2 = 3*a^4 := by ring
      _ = 16 := h4
  have hratio : (4/(t : ℝ))^2 = 3 := by
    rw [div_pow]
    apply (div_eq_iff (pow_ne_zero 2 (ne_of_gt htpos))).mpr
    nlinarith [hsq]
  have hs : Real.sqrt 3 = 4/(t : ℝ) :=
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by positivity)).mpr (by nlinarith [hratio])
  have hi : Irrational (Real.sqrt 3) := by
    simpa using (show Nat.Prime 3 by decide).irrational_sqrt
  apply hi
  refine ⟨4/t, ?_⟩
  push_cast
  exact hs.symm

end PolygonDissection.CyclicAngleField
