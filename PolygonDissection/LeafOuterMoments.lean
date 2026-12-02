import PolygonDissection.LeafLengthTargets

/-! Compare the two exterior moments after comparing each real face. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open LeafDirectionalBoundary LeafAntipodalRays
open scoped BigOperators Classical
noncomputable section
variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : A → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

theorem eq_of_face_moments (L : ℝ →+ ℝ) (u v : Plane)
    (pieces : ∀ i : A, edgeFace s (edge L v) (some i) = edgeFace t (edge L u) (some i)) :
    L unitAreaSide / unitAreaSide * shoe t none = L 1 * shoe s none := by
  classical
  have sb := balance_rule s (edge L v) (reverse L v) (prune L v)
  have tb := balance_rule t (edge L u) (reverse L u) (prune L u)
  simp_rw [pieces] at sb
  have e : edgeFace t (edge L u) none = edgeFace s (edge L v) none := by linarith only [sb,tb]
  simpa only [uniform_moment t none L u _ (triangle_edge_length t),
    uniform_moment s none L v _ (square_edge_length s),div_one] using e

end
end PolygonDissection.LeafLengthMoment
