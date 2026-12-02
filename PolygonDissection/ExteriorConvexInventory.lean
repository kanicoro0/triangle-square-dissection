import PolygonDissection.LeafExteriorFrameRows
import PolygonDissection.LeafTwoPassBound

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellOwnerWitness CellAngularFiber CellKernelCount LeafAngleDemand LeafFrameRows
open LeafSharedRawSurplus SharedFrameLayout FramePointScores LeafFrameInventory LeafUnorientedFrame
open SharedFrameSector
open scoped BigOperators Classical
noncomputable section

private theorem marked (f : Fin 3 → RigidMotion) (u : Bool × Frame) :
    mark f Set.univ u=true := decide_eq_true ⟨u,Set.mem_univ _,Relation.EqvGen.refl _⟩

private theorem convex_sum {Q : Option (Fin 3) → Set Plane} (w : Raw Q)
    [∀ p : Plane, Fintype (Fiber w.data p)] (C : Finset Plane) (side : Bool) (f : Fin 3 → RigidMotion)
    (cl : ∀ i, IsClosed (Q i)) (reg : ∀ i, closure (interior (Q i))=Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (original : ∀ p∈C, side=true ∨ degree w.data p=2)
    (grid : ∀ p (e : Fiber w.data p), e.val.1=none → units w e=if p∈C then if side then 9 else 10 else 6) :
    (∑ p : ↥w.vertices, convexity (role w C p)) =
    ∑ p ∈ w.vertices, ∑ d ∈ trueSectors w.data p, cc (readSector w side f ∅ ∅ d.val).1 := by
  let tri : Set (Bool × Frame) := if side then ∅ else Set.univ
  let sq : Set (Bool × Frame) := if side then Set.univ else ∅
  have each (p : ↥w.vertices) : (row w side f tri sq p.val).1=convexity (role w C p) := by
    obtain ⟨pos,sum⟩ := total w p.property cl reg dis
    by_cases out : onExterior w.data p.val
    · obtain ⟨d,loc,own⟩ := out
      let e : Fiber w.data p.val := ⟨d,loc⟩
      apply (exterior w C side f tri sq p e own pos sum (grid _ e own) (original _ ) ?_ ?_).1
      · intro _; cases side <;> simp [label,marks,tri,sq,marked]
      · intro g _; cases side <;> simp [label,marks,tri,sq,mark]
    · exact (interior w C side f tri sq p out pos sum).1
  simp_rw [← each]
  rw [Finset.sum_coe_sort_eq_attach,Finset.sum_attach w.vertices (fun p => (row w side f tri sq p).1)]
  apply Finset.sum_congr rfl
  intro p _
  exact map_sum (AddMonoidHom.fst ℤ (ℤ × ℤ)) _ _

/-- Congruence of all genuine piece corners preserves the total number
of convex corners minus reflex corners. Neutral ordinary bends cancel
inside each placement; both inventories come from the same polygons. -/
theorem actual_convex_inventory {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    ∑ p, convexity (role t triangleCorners p) = ∑ p, convexity (role s squareCorners p) := by
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨tc,tr,_,td⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,sd⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  rw [convex_sum t triangleCorners false f tc tr td (fun p h => Or.inr (triangle_corner_profile t hp ct dt f cs p h).1)
      (fun p d he => by simp only [units,triangle_exterior_angle t p d he,Bool.false_eq_true,if_false]
                        exact mul_div_cancel_right₀ _ (by positivity)),
      convex_sum s squareCorners true f sc sr sd (fun _ _ => Or.inl rfl)
      (fun p d he => by simp only [units,square_exterior_angle s p d he,if_true]
                        exact mul_div_cancel_right₀ _ (by positivity))]
  exact global t s f (fun _ => rfl) tc tr sc sr ∅ ∅ (fun x => cc x.1)

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_convex_inventory
