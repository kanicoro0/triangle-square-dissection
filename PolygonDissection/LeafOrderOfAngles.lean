import PolygonDissection.LeafActualRelativeOrder

/-! Angles outside the coefficient field force the relative motion of
the two remaining owners to have finite order on the whole plane. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open LeafRealAngleFiber LeafVDAngleBalance
open scoped Classical
noncomputable section

variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : A → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

include s in
theorem order_of_field_angles (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (a b : A) (K : Subfield ℝ) (grid : GridField K) (sqrt3 : Real.sqrt 3 ∈ K) (hn : unitAreaSide ∉ K)
    (ang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      c.val.1 ≠ a → c.val.1 ≠ b → realAngle t.data t.cornerEquivalence c ∈ angleUnits K) :
    IsOfFinOrder ((f a).toEquiv.trans (f b).toEquiv.symm) := by
  classical
  by_contra inf
  obtain ⟨c,hc⟩ := exceptional_corner f t s hp ct cs dt ds hang K grid sqrt3 hn
  have unit : (1:ℝ) ∈ angleUnits K := by
    rw [unit_mem_iff]; simp only [one_mul]
    exact ⟨by simpa using grid.1 1,by simpa using grid.2 1⟩
  have six : (6:ℝ) ∈ angleUnits K := by simpa using (angleUnits K).nsmul_mem unit 6
  have h := LeafActualRelativeOrder.angle_subgroup f t s a b inf hp ct cs dt ds (angleUnits K) unit
    (fun j ha hb => (angleUnits K).sub_mem (ang j ha hb) six) c
  exact hc (by simpa using (angleUnits K).add_mem h six)

end
end PolygonDissection.LeafLengthMoment
