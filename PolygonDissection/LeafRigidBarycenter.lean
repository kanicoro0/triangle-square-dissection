import PolygonDissection.RigidAffineColumns
import PolygonDissection.LeafRigidFiniteOrder
import PolygonDissection.LeafRigidCorners

namespace PolygonDissection.LeafRigidFiniteOrder
open ProblemStatement ProblemArea
open scoped BigOperators
noncomputable section

theorem fixed_of_finite (g : RigidMotion) (h : IsOfFinOrder g.toEquiv) : ∃ x, g.toEquiv x = x := by
  classical
  obtain ⟨n,pos,cycle⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  let x (i : ℕ) : Plane := (g.toEquiv^i) 0
  let z := ∑ i ∈ Finset.range n, x i
  let M := linearColumns (g.toEquiv (1,0)-g.toEquiv (0,0)) (g.toEquiv (0,1)-g.toEquiv (0,0))
  have step (i) : x (i+1) = g.toEquiv (0,0) + M (x i) := by
    simp only [x,pow_succ',Equiv.Perm.mul_apply]; exact rigid_affine g _
  have closed : x n = x 0 := by simp [x,cycle]
  have sumStep : (∑ i ∈ Finset.range n, x (i+1)) = z := by
    have e : z + x n = (∑ i ∈ Finset.range n, x (i+1)) + x 0 :=
      (Finset.sum_range_succ x n).symm.trans (Finset.sum_range_succ' x n)
    rw [closed] at e
    exact (add_right_cancel e).symm
  simp_rw [step] at sumStep
  rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_range,← map_sum] at sumStep
  change n • g.toEquiv (0,0) + M z = z at sumStep
  have nz : (n:ℝ) ≠ 0 := by exact_mod_cast pos.ne'
  refine ⟨(n:ℝ)⁻¹ • z,?_⟩
  rw [rigid_affine]
  change g.toEquiv (0,0) + M ((n:ℝ)⁻¹ • z) = _
  rw [map_smul]
  conv_rhs => rw [← sumStep]
  simp [smul_add,← Nat.cast_smul_eq_nsmul ℝ,smul_smul,nz]

theorem pair_coincidence (g h : RigidMotion) (fin : IsOfFinOrder (g.toEquiv.trans h.toEquiv.symm)) :
    ∃ x, g.toEquiv x = h.toEquiv x := by
  let m : RigidMotion := ⟨g.toEquiv.trans h.toEquiv.symm,fun x y =>
    ((LeafRigidCorners.inverseMotion h).preserves _ _).trans (g.preserves x y)⟩
  obtain ⟨x,hx⟩ := fixed_of_finite m fin
  exact ⟨x,(h.toEquiv.apply_symm_apply _).symm.trans (congrArg h.toEquiv hx)⟩

end
end PolygonDissection.LeafRigidFiniteOrder
#print axioms PolygonDissection.LeafRigidFiniteOrder.pair_coincidence
