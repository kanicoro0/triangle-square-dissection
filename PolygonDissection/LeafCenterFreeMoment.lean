import PolygonDissection.LeafOwnerDirections
import PolygonDissection.LeafWeightedFrame
import PolygonDissection.LeafOuterMoments

/-! Moving the center of the length moment has zero net effect on a
closed face with angles over the coefficient field. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement LeafRawPlacement LeafProjectedArea LeafRawTargetProfile LeafRealAngleFiber
open LeafVDAngleBalance LeafDirectionalBoundary LeafAffineLineBalance LeafAntipodalRays
open RigidRayAction CommonEdgeOwners
open scoped BigOperators Classical
noncomputable section

def projectedLength (K : Subfield ℝ) (ℓ : ℝ →ₗ[K] K) : ℝ →+ ℝ := K.subtype.toAddMonoidHom.comp ℓ.toAddMonoidHom

theorem edge_shift (K : Subfield ℝ) (ℓ : ℝ →ₗ[K] K) (u v p q : Plane) (ne : p ≠ q) :
    let c := displacement q p
    edge (projectedLength K ℓ) u p q - edge (projectedLength K ℓ) v p q =
      ((ℓ ‖c‖ : ℝ) * Real.cos c.arg) * (u.2-v.2) -
      ((ℓ ‖c‖ : ℝ) * Real.sin c.arg) * (u.1-v.1) := by
  dsimp only
  have nz := LeafAngleSupply.displacement_ne _ _ ne
  have len : mag (q-p) = ‖displacement q p‖ := by
    simp [mag,Complex.norm_def,Complex.normSq_apply,displacement,pow_two]
  rw [Complex.cos_arg nz,Complex.sin_arg]
  simp only [edge,moment,len,projectedLength,AddMonoidHom.comp_apply,LinearMap.toAddMonoidHom_coe,
    Subfield.subtype_apply]
  dsimp [score,AffineSectorTransport.det,displacement]
  ring

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (t : Raw Q)

theorem center_free (i : A) (K : Subfield ℝ) (ℓ : ℝ →ₗ[K] K)
    (angles : ∀ c : RealCorner (Q := Q), c.val.1 = i → realAngle t.data t.cornerEquivalence c ∈ angleUnits K)
    (u v : Plane) :
    edgeFace t (edge (projectedLength K ℓ) u) (some i) =
      edgeFace t (edge (projectedLength K ℓ) v) (some i) := by
  classical
  obtain ⟨α,dirs⟩ := owner_frame t i K angles
  let V := fun d : FaceStops t (some i) => chord t d.val
  obtain ⟨x,y⟩ := weighted_closure K ℓ V α (chord_sum t (some i)) dirs
  apply sub_eq_zero.mp
  unfold edgeFace
  rw [← Finset.sum_sub_distrib]
  trans (∑ j, (((ℓ ‖V j‖ : ℝ) * Real.cos (V j).arg) * (u.2-v.2) -
    ((ℓ ‖V j‖ : ℝ) * Real.sin (V j).arg) * (u.1-v.1)))
  · apply Finset.sum_congr rfl
    intro j _; exact edge_shift K ℓ u v _ _ ((onOwner t (some i)).edge j).1
  rw [Finset.sum_sub_distrib,← Finset.sum_mul,← Finset.sum_mul,x,y]; ring

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.center_free
