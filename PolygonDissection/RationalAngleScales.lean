import PolygonDissection.CyclicAngleField
import PolygonDissection.TargetScaleFunctional

/-!
# A common field for rational angles and independent target scales

The common field uses the cyclic-field obstruction and the independent
target scales. No additional assumption on a geometric dissection.
The input list consists of rational multiples of pi, not arbitrary angles.
-/
noncomputable section

namespace PolygonDissection.RationalAngleScales
open CyclicAngleField PolynomialEigenvalue
open scoped BigOperators

/-- A product of denominators suffices; no lcm or reduced-form computation
is needed. The induction also covers the empty list. -/
theorem common_denominator (rs : List ℚ) :
    ∃ D : ℕ, 0 < D ∧ ∀ r ∈ rs, ∃ k : ℤ,
      (r : ℝ) * (D : ℝ) = (k : ℝ) := by
  induction rs with
  | nil =>
    exact ⟨1, by decide, by simp⟩
  | cons r rs ih =>
    obtain ⟨D,hD,h⟩ := ih
    refine ⟨D*r.den,Nat.mul_pos hD (Nat.pos_of_ne_zero r.den_nz),?_⟩
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · refine ⟨q.num*(D : ℤ),?_⟩
      have hd : (q.den : ℝ) ≠ 0 := by exact_mod_cast q.den_nz
      rw [Rat.cast_def, Nat.cast_mul, Int.cast_mul, Int.cast_natCast]
      field_simp [hd] <;> ring
    · obtain ⟨k,hk⟩ := h q hq
      refine ⟨k*(r.den : ℤ),?_⟩
      push_cast
      rw [← mul_assoc,hk]

/-- Interface shared by the forest and rational-relative-rotation cases.
All finite rational direction coefficients and sqrt(3) lie in the same
real subfield, and the target scale pair is independent over it. -/
theorem exists_angle_field (rs : List ℚ) (a : ℝ)
    (ha : 0 < a) (h4 : 3*a^4=16) :
    ∃ K : Subfield ℝ,
      Real.sqrt 3 ∈ K ∧
      (∀ r ∈ rs, Real.cos ((r : ℝ)*Real.pi) ∈ K ∧
        Real.sin ((r : ℝ)*Real.pi) ∈ K) ∧
      a ∉ K ∧ LinearIndependent K (scales a) := by
  obtain ⟨D,hD,h⟩ := common_denominator rs
  let m : ℕ := 12*D
  have hm : 0 < m := by dsimp [m]; omega
  letI : NeZero m := ⟨ne_of_gt hm⟩
  have hDr : (D : ℝ) ≠ 0 := by exact_mod_cast (ne_of_gt hD)
  have hθ : angle m = Real.pi/(6*(D : ℝ)) := by
    unfold angle m
    push_cast
    field_simp [hDr] <;> ring
  have hhalf : ((3*(D : ℤ) : ℤ) : ℝ)*angle m = Real.pi/2 := by
    rw [hθ]
    push_cast
    field_simp [hDr] <;> ring
  have hsix : ((D : ℤ) : ℝ)*angle m = Real.pi/6 := by
    rw [hθ]
    push_cast
    field_simp [hDr] <;> ring
  let K := evalField (Real.cos (angle m))
  have hnot : a ∉ K := side_not_mem m a ha h4
  refine ⟨K,sqrt_three_mem m (D : ℤ) hsix,?_,hnot,
    independent_scales K a hnot⟩
  intro r hr
  obtain ⟨k,hk⟩ := h r hr
  have he : ((6*k : ℤ) : ℝ)*angle m = (r : ℝ)*Real.pi := by
    rw [hθ]
    push_cast
    rw [← hk]
    field_simp [hDr] <;> ring
  rw [← he]
  exact ⟨grid_cos_mem m (6*k),grid_sin_mem m (6*k) (3*(D : ℤ)) hhalf⟩

/-- Recover the coefficients of an orthogonal map from a single unit
direction and its image, with the determinant sign. The target direction
may be the negated oriented edge direction in the reflecting case.
No trigonometric difference formula is needed. -/
theorem orthogonal_entries_mem (K : Subfield ℝ)
    (A B C D e x y u v : ℝ)
    (hcol : A^2+C^2=1) (horth : A*B+C*D=0)
    (hdet : A*D-B*C=e) (he : e=1 ∨ e=(-1))
    (hunit : x^2+y^2=1)
    (hu : A*x+B*y=u) (hv : C*x+D*y=v)
    (hx : x∈K) (hy : y∈K) (hU : u∈K) (hV : v∈K) :
    A∈K ∧ B∈K ∧ C∈K ∧ D∈K := by
  have hB : B = -e*C := by
    calc
      B = (A^2+C^2)*B := by rw [hcol,one_mul]
      _ = A*(A*B+C*D)-C*(A*D-B*C) := by ring
      _ = -e*C := by rw [horth,hdet]; ring
  have hD : D = e*A := by
    calc
      D = (A^2+C^2)*D := by rw [hcol,one_mul]
      _ = A*(A*D-B*C)+C*(A*B+C*D) := by ring
      _ = e*A := by rw [horth,hdet]; ring
  have hA : A = x*u+e*y*v := by
    calc
      A = (x^2+y^2)*A := by rw [hunit,one_mul]
      _ = x*u+e*y*v := by
        rw [← hu,← hv,hB,hD]
        rcases he with rfl | rfl <;> ring
  have hC : C = x*v-e*y*u := by
    calc
      C = (x^2+y^2)*C := by rw [hunit,one_mul]
      _ = x*v-e*y*u := by
        rw [← hu,← hv,hB,hD]
        rcases he with rfl | rfl <;> ring
  have heK : e∈K := by
    rcases he with rfl | rfl
    · exact K.one_mem
    · exact K.neg_mem K.one_mem
  have hAK : A∈K := by
    rw [hA]
    exact K.add_mem (K.mul_mem hx hU) (K.mul_mem (K.mul_mem heK hy) hV)
  have hCK : C∈K := by
    rw [hC]
    exact K.sub_mem (K.mul_mem hx hV) (K.mul_mem (K.mul_mem heK hy) hU)
  refine ⟨hAK,?_,hCK,?_⟩
  · rw [hB]
    exact K.mul_mem (K.neg_mem heK) hCK
  · rw [hD]
    exact K.mul_mem heK hAK

end PolygonDissection.RationalAngleScales
