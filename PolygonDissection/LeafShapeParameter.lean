import PolygonDissection.LeafRationalShoe
import PolygonDissection.LeafActualGridField

namespace PolygonDissection.LeafLengthMoment
open ProblemStatement LeafRawTargetProfile LeafProjectedArea Polynomial
noncomputable section

/-- If a single real parameter generates the target scale over a field
missing that scale, it has a nonzero polynomial over that field. -/
theorem algebraic_parameter (K : Subfield ℝ) (hn : unitAreaSide ∉ K) (z : ℝ)
    (mem : unitAreaSide ∈ IntermediateField.adjoin K {z}) : IsAlgebraic K z := by
  obtain ⟨p,q,eq⟩ := (IntermediateField.mem_adjoin_simple_iff K _).mp mem
  have nq : aeval z q ≠ 0 := by intro hz; rw [hz,div_zero] at eq; exact unit_side_pos.ne' eq
  have lq : q.leadingCoeff ≠ 0 := fun h => nq (by rw [leadingCoeff_eq_zero.mp h,map_zero])
  have cross := (eq_div_iff nq).mp eq
  let F : K[X] := C 3 * p^4 - C 16 * q^4
  refine ⟨F,?_,?_⟩
  · intro zero
    have h : C (3:K) * p^4 = C (16:K) * q^4 := sub_eq_zero.mp zero
    have lead := congrArg Polynomial.leadingCoeff h
    simp only [leadingCoeff_mul,leadingCoeff_C,leadingCoeff_pow] at lead
    let w := p.leadingCoeff / q.leadingCoeff
    have h4 : 3*w^4 = 16 := by dsimp [w]; field_simp [lq]; exact lead
    have hw : 3*(w:ℝ)^4 = 16 := by exact congrArg Subtype.val h4
    have powEq : |(w:ℝ)|^4 = unitAreaSide^4 := by
      rw [← abs_pow,abs_of_nonneg (by positivity : 0 ≤ (w:ℝ)^4)]
      linarith only [hw,unit_side_fourth]
    have e := (pow_left_inj₀ (abs_nonneg (w:ℝ)) unit_side_pos.le (by decide : 4 ≠ 0)).mp powEq
    apply hn
    rw [← e]
    rcases le_or_gt 0 (w:ℝ) with hw|hw
    · rw [abs_of_nonneg hw]; exact w.property
    · rw [abs_of_neg hw]; exact K.neg_mem w.property
  · simp only [F,map_sub,map_mul,map_pow,aeval_C]
    rw [← cross,mul_pow]
    change (3:ℝ)*(unitAreaSide^4*(aeval z q)^4)-16*(aeval z q)^4=0
    linear_combination (aeval z q)^4 * unit_side_fourth

/-- Rational parametrization of the unit circle. The omitted pole
already has coordinates (-1,0). -/
theorem circle_parameter (K : Subfield ℝ) (x y : ℝ) (circle : x^2+y^2=1)
    (mem : y/(1+x) ∈ K) : x ∈ K ∧ y ∈ K := by
  by_cases h : 1+x=0
  · have ex : x = -1 := by linarith
    have ey : y = 0 := by rw [ex] at circle; nlinarith
    exact ⟨ex ▸ K.neg_mem K.one_mem,ey ▸ K.zero_mem⟩
  let u := y/(1+x)
  have eu : u*(1+x)=y := div_mul_cancel₀ _ h
  have eu2 : u^2*(1+x) = 1-x := by
    apply mul_right_cancel₀ h
    linear_combination (u*(1+x)+y)*eu + circle
  have pos : 1 + u^2 ≠ 0 := by positivity
  have ex : x = (1-u^2)/(1+u^2) := (eq_div_iff pos).mpr (by linarith only [eu2])
  have hx : x ∈ K := ex ▸ K.div_mem (K.sub_mem K.one_mem (K.pow_mem mem 2)) (K.add_mem K.one_mem (K.pow_mem mem 2))
  exact ⟨hx,eu ▸ K.mul_mem mem (K.add_mem K.one_mem hx)⟩

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.algebraic_parameter
