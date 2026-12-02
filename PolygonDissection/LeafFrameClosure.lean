import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Tactic.Ring

namespace PolygonDissection.LeafLengthMoment
open scoped BigOperators
noncomputable section

theorem frame_closure {I : Type*} [Fintype I] (v : I → ℂ) (α : ℝ) (closed : ∑ j, v j = 0) :
    (∑ j, ‖v j‖ * Real.cos (((v j).arg - α))) = 0 ∧
    (∑ j, ‖v j‖ * Real.sin (((v j).arg - α))) = 0 := by
  have re : ∑ j, (v j).re = 0 := by rw [← Complex.re_sum,closed]; rfl
  have im : ∑ j, (v j).im = 0 := by rw [← Complex.im_sum,closed]; rfl
  constructor
  · simp_rw [Real.cos_sub,mul_add,← mul_assoc,Complex.norm_mul_cos_arg,Complex.norm_mul_sin_arg]
    rw [Finset.sum_add_distrib,← Finset.sum_mul,← Finset.sum_mul,re,im]; ring
  · simp_rw [Real.sin_sub,mul_sub,← mul_assoc,Complex.norm_mul_cos_arg,Complex.norm_mul_sin_arg]
    rw [Finset.sum_sub_distrib,← Finset.sum_mul,← Finset.sum_mul,re,im]; ring

end
end PolygonDissection.LeafLengthMoment
