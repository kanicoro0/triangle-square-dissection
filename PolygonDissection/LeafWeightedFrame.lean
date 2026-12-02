import PolygonDissection.LeafFrameClosure

/-! A field-linear projection of edge lengths preserves the zero vector
sum around a closed face if all its directions belong to one rotated
field frame. The frame need not itself have coordinates in that field. -/
namespace PolygonDissection.LeafLengthMoment
open Set
open scoped BigOperators
noncomputable section

theorem weighted_closure {I : Type*} [Fintype I] (K : Subfield ℝ) (ℓ : ℝ →ₗ[K] K)
    (v : I → ℂ) (α : ℝ) (closed : ∑ j, v j = 0)
    (dirs : ∀ j, Real.cos ((v j).arg-α) ∈ K ∧ Real.sin ((v j).arg-α) ∈ K) :
    (∑ j, (ℓ ‖v j‖ : ℝ) * Real.cos (v j).arg) = 0 ∧
    (∑ j, (ℓ ‖v j‖ : ℝ) * Real.sin (v j).arg) = 0 := by
  have project (c : I → ℝ) (hc : ∀ j, c j ∈ K) (e : (∑ j, ‖v j‖ * c j) = 0) :
      (∑ j, (ℓ ‖v j‖ : ℝ) * c j) = 0 := by
    let k (j : I) : K := ⟨c j,hc j⟩
    have h (j : I) : ‖v j‖ * c j = k j • ‖v j‖ := mul_comm _ _
    simp_rw [h] at e
    have E := congrArg ℓ e
    simp only [map_sum,map_smul,map_zero,smul_eq_mul] at E
    change (∑ j, (ℓ ‖v j‖ : ℝ) * (k j : ℝ)) = 0
    exact_mod_cast (show (∑ j, ℓ ‖v j‖ * k j) = 0 by simpa only [mul_comm] using E)
  obtain ⟨x,y⟩ := frame_closure v α closed
  have cx := project _ (fun j => (dirs j).1) x
  have sy := project _ (fun j => (dirs j).2) y
  have co (j : I) : Real.cos (v j).arg =
      Real.cos ((v j).arg-α)*Real.cos α - Real.sin ((v j).arg-α)*Real.sin α := by
    rw [← Real.cos_add,sub_add_cancel]
  have si (j : I) : Real.sin (v j).arg =
      Real.sin ((v j).arg-α)*Real.cos α + Real.cos ((v j).arg-α)*Real.sin α := by
    rw [← Real.sin_add,sub_add_cancel]
  constructor
  · simp_rw [co,mul_sub,← mul_assoc]
    rw [Finset.sum_sub_distrib,← Finset.sum_mul,← Finset.sum_mul,cx,sy]; ring
  · simp_rw [si,mul_add,← mul_assoc]
    rw [Finset.sum_add_distrib,← Finset.sum_mul,← Finset.sum_mul,cx,sy]; ring

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.weighted_closure
