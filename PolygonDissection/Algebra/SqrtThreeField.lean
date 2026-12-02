import PolygonDissection.Algebra.PlaneNorm
import Mathlib.Data.Real.Irrational

/-! The real quadratic coefficient field shared by the free-parameter
obstruction and the concrete quartic example. -/
namespace PolygonDissection.SqrtThreeField
open PlaneNorm
noncomputable section

abbrev α := Real.sqrt 3
def rationals : Subfield ℝ := (Rat.castHom ℝ).fieldRange
def base := step rationals α

theorem alpha_irr : Irrational α := by simpa [α] using (Nat.Prime.irrational_sqrt (by decide : Nat.Prime 3))
theorem alpha_sq : α^2=3 := Real.sq_sqrt (by norm_num)
theorem alpha_base : α∈base := Subfield.subset_closure (Set.mem_insert _ _)

private theorem coeff {a b c d : ℚ}
    (eq : (a:ℝ)+b*α=(c:ℝ)+d*α) : a=c ∧ b=d := by
  by_cases same : b=d
  · subst d
    exact ⟨by exact_mod_cast add_right_cancel eq,rfl⟩
  · exfalso
    have nz : ((b:ℝ)-d)≠0 := sub_ne_zero.mpr (by exact_mod_cast same)
    have e : α=((c-a)/(b-d):ℚ) := by
      push_cast
      apply (eq_div_iff nz).mpr
      linarith only [eq,sub_mul (b:ℝ) d α,mul_comm α ((b:ℝ)-d)]
    exact alpha_irr ⟨_,e.symm⟩

private theorem coordinates {x : ℝ} (hx : x∈base) :
    ∃ A B : ℚ, x=(A:ℝ)+B*α := by
  obtain ⟨a,b,e⟩ := pair_form rationals α
    (alpha_sq ▸ (show (3:ℝ)∈rationals from ⟨3,by norm_num⟩)) alpha_irr hx
  obtain ⟨A,hA⟩ := a.property
  obtain ⟨B,hB⟩ := b.property
  exact ⟨A,B,by simpa only [show (A:ℝ)=a from hA,show (B:ℝ)=b from hB] using e⟩

/-- The smaller field fails the norm test already at its second real place. -/
theorem base_non_norm : ¬Represented base α := by
  rintro ⟨u,v,e⟩
  obtain ⟨a,b,hu⟩ := coordinates u.property
  obtain ⟨c,d,hv⟩ := coordinates v.property
  have co : ((a^2+3*b^2+c^2+3*d^2:ℚ):ℝ)+((2*a*b+2*c*d:ℚ):ℝ)*α=((0:ℚ):ℝ)+((1:ℚ):ℝ)*α := by
    push_cast
    rw [zero_add,one_mul]
    calc
      _ = (u:ℝ)^2+(v:ℝ)^2 := by rw [hu,hv]; linear_combination -((b:ℝ)^2+(d:ℝ)^2)*alpha_sq
      _ = α := e.symm
  obtain ⟨zero,one⟩ := coeff co
  have b0 : b=0 := by by_contra ne; nlinarith [sq_nonneg a,sq_pos_of_ne_zero ne,sq_nonneg c,sq_nonneg d]
  have d0 : d=0 := by by_contra ne; nlinarith [sq_nonneg a,sq_nonneg b,sq_nonneg c,sq_pos_of_ne_zero ne]
  simp [b0,d0] at one

theorem norm_square {x : ℝ} (hx : x∈base) (u v : ℚ)
    (eq : x^2=(u:ℝ)+v*α) : IsSquare (u^2-3*v^2) := by
  obtain ⟨A,B,e⟩ := coordinates hx
  have co : ((A^2+3*B^2:ℚ):ℝ)+((2*A*B:ℚ):ℝ)*α=(u:ℝ)+v*α := by
    rw [← eq,e]
    push_cast
    linear_combination -(B:ℝ)^2 * alpha_sq
  obtain ⟨p,q⟩ := coeff co
  exact ⟨A^2-3*B^2,by rw [← p,← q]; ring⟩

end
end PolygonDissection.SqrtThreeField
