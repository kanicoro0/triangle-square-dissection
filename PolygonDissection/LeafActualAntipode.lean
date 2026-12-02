import PolygonDissection.LeafAntipodalRays
import PolygonDissection.LeafRawPair

/-! A triangle side ray must be connected to its own antipode through
actual edge transports and positive scalings in the two placements. -/
namespace PolygonDissection.LeafAntipodalRays
open Set ProblemStatement LeafRawPlacement CommonEdgeOwners LeafProjectedArea LeafDirectionalBoundary
open LeafRawTargetProfile TargetCornerOwnership
open scoped Classical
noncomputable section
variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : A → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

def actualEdge (i : A) (p q : Plane) : Prop :=
  ∃ d : FaceStops t (some i), t.edges.p d.val = p ∧ t.edges.q d.val = q

def SideReversal : Prop := ∃ i j : Fin 3, i ≠ j ∧
  let v := corner unitAreaSide j - corner unitAreaSide i
  Connected f (actualEdge t) (false,v) (false,-v)

include s in
theorem of_placements (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    SideReversal t f := by
  classical
  by_contra! no
  apply impossible_of_transport t f s (valuation f (actualEdge t) false) (valuation f (actualEdge t) true) _ _ hp ct cs dt ds
  · intro i j hij
    let v := corner unitAreaSide j - corner unitAreaSide i
    have ne : ¬ Connected f (actualEdge t) (false,v) (false,-v) := fun h => no ⟨i,j,hij,h⟩
    have norm : mag v = unitAreaSide := by
      change Real.sqrt (sqDist (corner unitAreaSide j) (corner unitAreaSide i)) = _
      rw [corner_dist _ _ _ hij.symm,Real.sqrt_sq unit_side_pos.le]
    change raySign _ _ false v * mag v = _ ∨ raySign _ _ false v * mag v = _
    rcases values _ _ ne with h | h <;> simp [h,norm]
  · intro i x
    exact transport_edge f (actualEdge t) i _ _ ⟨x,rfl,rfl⟩

theorem of_normalized (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      SideReversal t f := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,_⟩ := LeafRawPair.exists_of_normalized h
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,of_placements t f s hp ct cs dt ds⟩

end
end PolygonDissection.LeafAntipodalRays
#print axioms PolygonDissection.LeafAntipodalRays.of_placements
#print axioms PolygonDissection.LeafAntipodalRays.of_normalized
