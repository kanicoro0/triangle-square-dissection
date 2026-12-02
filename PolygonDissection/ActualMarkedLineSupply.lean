import PolygonDissection.ActualOwnerAngleSupply
import PolygonDissection.LeafFullIrrationalFlow
import PolygonDissection.LeafSingleFlatPhase
import PolygonDissection.LeafTwoExceptionalLines

/-! Extract the angle-field obstruction, the balanced flow and the
positioned line constraints on a single pair of real subdivisions. -/
namespace PolygonDissection.ActualMarkedLineSupply
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea
open LeafLengthMoment LeafRealAngleFiber LeafVDAngleBalance LeafActualNonforest
open LeafRawTargetProfile LeafSingleFlatLine LeafTwoExceptionalLines LeafRigidOrientation

theorem of_dissection (a h : ℝ) (ha : 0<a) (hh : 0<h) (T S : Set Plane)
    (tri : RigidImage (triangle a) T) (sq : RigidImage (square h) S)
    (areas : ProblemArea.area T=ProblemArea.area S) (dis : AtMostThree SimplePolygon T S) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      FullIrrationalFlow f t s ∧
      (∀ i, OwnerSupport t f s i ∧
        ∀ (K : Subfield ℝ) (skipped : RealCorner (Q := withExterior (triangle unitAreaSide) P)),
        (∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P), c.val.1=i → c≠skipped →
          realAngle t.data t.cornerEquivalence c ∈ angleUnits K) → unitAreaSide ∈ K) ∧
      Nat.card (Pass t triangleCorners ⊕ Pass s squareCorners) ≤ 3 ∧
      (Subsingleton (Pass t triangleCorners ⊕ Pass s squareCorners) →
        ∃ i, ∀ q : ℚ, colX (f i) ≠ (Real.cos ((q:ℝ)*Real.pi),Real.sin ((q:ℝ)*Real.pi))) ∧
      ∀ K, Real.sqrt 3 ∈ K → (∀ i, MatrixOver K (f i)) → unitAreaSide ∉ K →
        Nat.card (Exceptional f t s K)=2 ∧
        ∀ x y : Exceptional f t s K, Reaches f (site t s triangleCorners squareCorners x.val)
          (site t s triangleCorners squareCorners y.val) := by
  have norm := ProblemNormalization.normalize_dissection a h ha hh
    ((ProblemArea.placed_equal_area a h ha.le hh.le tri sq).mp areas) tri sq dis
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,angles⟩ := LeafRawPair.exists_of_normalized norm
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,full_irrational_flow f t s hp ct cs dt ds angles,
    fun i => ⟨owner_support_of_pair t f s hp ct cs dt ds angles i,
      angle_field_without_constants t f s hp ct cs dt ds angles i⟩,
    LeafActualPassCount.at_most_three f t s hp ct cs dt ds,
    LeafSingleFlatPhase.nonrational f t s hp ct cs dt ds,
    fun K hk hm miss => ⟨exactly_two f t s hp ct cs dt ds K hk hm miss,
      same_orbit f t s hp ct cs dt ds K hk hm miss⟩⟩

end PolygonDissection.ActualMarkedLineSupply
#print axioms PolygonDissection.ActualMarkedLineSupply.of_dissection
