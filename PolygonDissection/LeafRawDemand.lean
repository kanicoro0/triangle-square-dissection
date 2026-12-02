import PolygonDissection.LeafRawVDProfile
import PolygonDissection.LeafRawTargetProfile

/-! The actual shifted vertex budgets and their realization by the common
angle flow form one interface for rank, circuit and weighted-name consumers. -/
namespace PolygonDissection.LeafRawDemand
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRealPieces LeafVDAngleBalance LeafActualAngleBridge LeafRawVDProfile
open LeafRealAngleFiber CellAngularFiber LeafAngleDemand CellAngleAccounting
open LeafComponentBalance
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 3000

variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))


def actualBudget {U : A → Set Plane} (tri : Raw (withExterior (triangle unitAreaSide) P))
    (sq : Raw (withExterior (square 1) U))
    (z : LeafActualVD.V (piecesOnly tri.edges) (piecesOnly sq.edges)) : ℤ :=
  if z.val.1 then -sq.budget squareCorners 3 z.val.2 else tri.budget triangleCorners 4 z.val.2

theorem realize [Fintype (LeafActualVD.Edge (piecesOnly t.edges) (piecesOnly s.edges) f)]
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = (realAngle t.data t.cornerEquivalence) c) :
    ∀ z, demand (LeafActualVD.src (piecesOnly t.edges) (piecesOnly s.edges) f (fun _ => rfl))
      (LeafActualVD.dst (piecesOnly t.edges) (piecesOnly s.edges) f (fun _ => rfl))
      (weight (piecesOnly t.edges) (piecesOnly s.edges) f (fun _ => rfl)
        (realAngle t.data t.cornerEquivalence)) z = (actualBudget t s z : ℝ) := by
  classical
  let triEdges := piecesOnly t.edges
  let sqEdges := piecesOnly s.edges
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  letI : Fintype (RealCorner (Q := withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (raw t.data t.cornerEquivalence) (raw_injective t.data t.cornerEquivalence)
  letI : Fintype (RealCorner (Q := withExterior (square 1) (fun i => (f i).toEquiv '' P i))) :=
    Fintype.ofInjective (raw s.data s.cornerEquivalence) (raw_injective s.data s.cornerEquivalence)
  have hq (i : A) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  let b := actualBudget t s
  have hb := demand_from_raw t.data s.data t.cornerEquivalence s.cornerEquivalence
    t.corner_coordinates s.corner_coordinates f (fun _ => rfl) triEdges sqEdges t.piece_start hang b (by
      rintro ⟨⟨side,p⟩,hz⟩ hh
      change side = false at hh; subst side
      have mem := point_mem_of_true t p ((tagged_iff t s false p).mp hz)
      simpa [b,actualBudget] using triangle_budget t hp ct dt p mem) (by
      rintro ⟨⟨side,p⟩,hz⟩ hh
      change side = true at hh; subst side
      have mem := point_mem_of_true s p ((tagged_iff t s true p).mp hz)
      simpa [b,actualBudget] using square_budget s hq cs ds p mem)
  exact hb

end
end PolygonDissection.LeafRawDemand
