import PolygonDissection.ExteriorZeroComplete
import PolygonDissection.ExteriorBaseAssembly

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafSingleFlatLine LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
noncomputable section
set_option maxRecDepth 14000
set_option maxHeartbeats 700000

private theorem tri_limit : (recorded 2).all (fun p => decide (p.2.2.1≤1))=true := by decide

/-- Exhaustive alternatives for the ordered *same real placements*. Two
passes exclusively on the triangle are excluded by the actual word census. -/
theorem positive_cases {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (mirror : Bool) (order : (∀ i, decide (orientation (f i)≠1)=mirror) ∨ Mixed f mirror) :
    let a := Nat.card (Pass t triangleCorners)
    let b := Nat.card (Pass s squareCorners)
    a+b=1 ∨ (a=1 ∧ b=1) ∨ (a=0 ∧ b=2) := by
  dsimp only
  have bound := LeafTwoPassBound.actual_bound f t s hp ct cs dt ds
  rw [Nat.card_sum] at bound
  by_cases zero : Nat.card (Pass t triangleCorners)+Nat.card (Pass s squareCorners)=0
  · exact (no_zero_pass f t s hp ct cs dt ds (by omega) (by omega) mirror order).elim
  by_cases one : Nat.card (Pass t triangleCorners)+Nat.card (Pass s squareCorners)=1
  · exact Or.inl one
  have two : Nat.card (Pass t triangleCorners)+Nat.card (Pass s squareCorners)=2 := by omega
  obtain ⟨i,j,mem,_⟩ := actual_base_assembly f t s hp ct cs dt ds
  rw [two] at mem
  have limit : Nat.card (Pass t triangleCorners)≤1 := of_decide_eq_true (List.all_eq_true.mp tri_limit _ mem)
  omega
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.positive_cases
