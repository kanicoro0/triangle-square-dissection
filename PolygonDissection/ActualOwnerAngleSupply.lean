import PolygonDissection.LeafOwnerAngleField
import PolygonDissection.ProblemArea
import PolygonDissection.ProblemNormalizationClosure

/-! An existential necessary condition starting with arbitrary placed
equal-area targets. Both angle fields and all flow supports are read
on the same normalized pair of genuine placements. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRealAngleFiber LeafVDAngleBalance

theorem equal_area_owner_angles (a h : ℝ) (ha : 0 < a) (hh : 0 < h)
    (T S : Set Plane) (tri : RigidImage (triangle a) T) (sq : RigidImage (square h) S)
    (areas : ProblemArea.area T = ProblemArea.area S) (dissection : AtMostThree SimplePolygon T S) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      ∀ i, OwnerSupport t f s i ∧
        ∀ (K : Subfield ℝ) (skipped : RealCorner (Q := withExterior (triangle unitAreaSide) P)),
        (∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P), c.val.1 = i → c ≠ skipped →
          realAngle t.data t.cornerEquivalence c ∈ angleUnits K) → unitAreaSide ∈ K := by
  have normalized := ProblemNormalization.normalize_dissection a h ha hh
    ((ProblemArea.placed_equal_area a h ha.le hh.le tri sq).mp areas) tri sq dissection
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,angles⟩ := LeafRawPair.exists_of_normalized normalized
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,fun i => ⟨owner_support_of_pair t f s hp ct cs dt ds angles i,
    angle_field_without_constants t f s hp ct cs dt ds angles i⟩⟩

end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.equal_area_owner_angles
