import PolygonDissection.LeafLengthTargets

namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open TargetCornerOwnership LeafTrueRuns OrientedArea
open scoped BigOperators Classical
noncomputable section

theorem unit_wedge : unitAreaSide * (Real.sqrt 3 * unitAreaSide / 2) = 2 := by
  have h := Real.sq_sqrt (Real.sqrt_nonneg (3:ℝ))
  have hn : Real.sqrt (Real.sqrt 3) ≠ 0 := by positivity
  unfold unitAreaSide
  field_simp [hn]; nlinarith only [h]

theorem side_irrational : Irrational unitAreaSide := by
  rintro ⟨q,hq⟩
  have nz : (q:ℝ) ≠ 0 := hq ▸ unit_side_pos.ne'
  have irr : Irrational (Real.sqrt 3) := by simpa using Nat.prime_three.irrational_sqrt
  apply irr
  refine ⟨4/(q*q),?_⟩
  push_cast
  apply (div_eq_iff (mul_ne_zero nz nz)).mpr
  rw [hq]
  linarith only [unit_wedge]

variable {A : Type*} [Fintype A] {P : A → Set Plane} (t : Raw (withExterior (triangle unitAreaSide) P))
theorem rational_triangle_shoe : ∃ r : ℚ, (r:ℝ) = shoe t none ∧ r ≠ 0 := by
  classical
  let p (d : Exterior t) := t.edges.p d.val
  let q (d : Exterior t) := t.edges.q d.val
  have rat (d : Exterior t) : ∃ r : ℚ, (r:ℝ) = wedge (p d) (q d) := by
    obtain ⟨i,hi⟩ := (mem_triangleCorners _).mp ((triangle_stop_iff t d.val.val d.property).mp d.val.property)
    let e := exteriorNext t d
    obtain ⟨j,hj⟩ := (mem_triangleCorners _).mp ((triangle_stop_iff t e.val.val e.property).mp e.val.property)
    change p d = corner unitAreaSide i at hi
    change q d = corner unitAreaSide j at hj
    rw [hi,hj]
    fin_cases i <;> fin_cases j <;> norm_num [corner,wedge] <;>
      first | (refine ⟨0,?_⟩; push_cast; linarith only [unit_wedge]) |
        (refine ⟨2,?_⟩; push_cast; linarith only [unit_wedge]) |
        (refine ⟨-2,?_⟩; push_cast; linarith only [unit_wedge])
  choose c hc using rat
  have e : ((∑ d, c d : ℚ):ℝ) = shoe t none := by
    push_cast; change (∑ d, (c d:ℝ)) = ∑ d, wedge (p d) (q d); simp_rw [hc]
  refine ⟨_,e,?_⟩
  intro h
  exact triangle_shoe_ne t (by rw [← e,h]; norm_num)

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.rational_triangle_shoe
