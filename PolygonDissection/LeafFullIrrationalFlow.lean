import PolygonDissection.MarkedOwnerFlow
import PolygonDissection.LeafAllOwnerObstruction

namespace PolygonDissection.LeafActualNonforest
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafProjectedArea LeafRealPieces LeafVDAngleBalance LeafActualAngleBridge LeafRawVDProfile
open LeafRealAngleFiber LeafAngleDemand
noncomputable section
variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

def FullIrrationalFlow : Prop := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  letI : Fintype (LeafActualVD.Edge et es f) := Fintype.ofFinite _
  exact ∃ y, LeafColoredCirculation.Balanced (LeafActualVD.src et es f (fun _ => rfl))
    (LeafActualVD.dst et es f (fun _ => rfl)) (fun j => (c j).val.1) y ∧
    ∀ j, y j ≠ 0 ↔ ∀ q : ℚ, realAngle t.data t.cornerEquivalence (c j) ≠ q

theorem full_irrational_flow
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c)
    : FullIrrationalFlow f t s := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  letI : Fintype (LeafActualVD.Edge et es f) := Fintype.ofFinite _
  apply MarkedOwnerFlow.exact_support
  intro e irr
  obtain ⟨y,one,bal,kill⟩ := selected_flow f t s hp ct cs dt ds hang (c e) irr
  change y (c.symm (c e)) = 1 at one
  rw [c.symm_apply_apply] at one
  refine ⟨y,bal,by rw [one]; decide,?_⟩
  intro j h
  push_neg at h
  exact kill j h

end
end PolygonDissection.LeafActualNonforest
#print axioms PolygonDissection.LeafActualNonforest.full_irrational_flow
