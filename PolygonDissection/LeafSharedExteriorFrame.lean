import PolygonDissection.LeafExteriorFrameRows
import PolygonDissection.LeafRawTargetAngles

/-! A corner of one of the actual targets has a frame in the orbit of
a sector incident with an exterior line of the other target. -/
namespace PolygonDissection.LeafSharedExteriorFrame
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile CellOwnerWitness
open CellKernelCount CellAngularFiber LeafSharedRawSurplus SharedFrameLayout LeafUnorientedFrame
open LeafFrameInventory LeafFrameContact LeafFrameRows FramePointScores SharedFrameSector
open scoped BigOperators Classical
noncomputable section

private theorem local_rows {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
    (side : Bool) (f : Fin 3 → RigidMotion) (tri sq : Set (Bool × Frame))
    (closed : ∀ i, IsClosed (Q i)) (reg : ∀ i, closure (interior (Q i))=Q i)
    (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
    (source : (if side then sq else tri)=seeds w C side)
    (no : ¬ Touch w side f (if side then tri else sq))
    (orig : ∀ p ∈ C, side=true ∨ degree w.data p=2)
    (grid : ∀ p (e : Fiber w.data p), e.val.1=none →
      units w e=if p∈C then if side then 9 else 10 else 6)
    (p : ↥w.vertices) [Fintype (Fiber w.data p.val)] :
    Bounded side (role w C p) (row w side f tri sq p.val) := by
  obtain ⟨pos,sum⟩ := total w p.property closed reg dis
  by_cases o : onExterior w.data p.val
  · obtain ⟨a,ha,ex⟩ := o
    let e : Fiber w.data p.val := ⟨a,ha⟩
    apply exterior w C side f tri sq p e ex pos sum (grid p.val e ex) (orig p.val)
    · intro h
      have self := own f w C side a ex (ha.symm ▸ h)
      cases side <;> simpa [label,marks,← source] using self
    · intro d adj
      have miss := foreign w side f _ no e d ex adj
      cases side <;> exact miss
  · exact interior w C side f tri sq p o pos sum

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i)=triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))

include hp ct cs dt ds in
theorem contact : Touch s true f (seeds t triangleCorners false) ∨ Touch t false f (seeds s squareCorners true) := by
  classical
  by_contra! no
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  have hq (i) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨tc,tr,_,td⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,sd⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  let T := seeds t triangleCorners false
  let S := seeds s squareCorners true
  have hT := local_rows t triangleCorners false f T S tc tr td rfl no.2
    (fun p h => Or.inr (triangle_corner_profile t hp ct dt f cs p h).1)
    (fun p e he => by
      simp only [units,triangle_exterior_angle t p e he,Bool.false_eq_true,if_false]
      exact mul_div_cancel_right₀ _ (by positivity))
  have hS := local_rows s squareCorners true f T S sc sr sd rfl no.1 (fun _ _ => Or.inl rfl)
    (fun p e he => by
      simp only [units,square_exterior_angle s p e he,if_true]
      exact mul_div_cancel_right₀ _ (by positivity))
  have eq := global t s f (fun _ => rfl) tc tr sc sr T S score
  have equal : (∑ p : ↥t.vertices, row t false f T S p.val)=∑ p : ↥s.vertices, row s true f T S p.val := by
    rw [Finset.sum_coe_sort_eq_attach,Finset.sum_coe_sort_eq_attach,
      Finset.sum_attach t.vertices (fun p => row t false f T S p),Finset.sum_attach s.vertices (fun p => row s true f T S p)]
    exact eq
  have coord (j : Score →+ ℤ) : (∑ p : ↥t.vertices, j (row t false f T S p.val)) =
      ∑ p : ↥s.vertices, j (row s true f T S p.val) := by rw [← map_sum,← map_sum,equal]
  exact impossible _ _ (actual f t s hp ct cs dt)
    (fun p => (row t false f T S p.val).1) (fun p => (row t false f T S p.val).2.1)
    (fun p => (row t false f T S p.val).2.2) (fun p => (row s true f T S p.val).1)
    (fun p => (row s true f T S p.val).2.1) (fun p => (row s true f T S p.val).2.2)
    (fun p => hT p) (fun p => hS p) (coord (AddMonoidHom.fst _ _))
    (coord ((AddMonoidHom.fst _ _).comp (AddMonoidHom.snd _ _)))
    (coord ((AddMonoidHom.snd _ _).comp (AddMonoidHom.snd _ _)))

include hp ct cs dt ds in
theorem shared_line : ∃ (d : Occurrence t.n t.s) (e : Occurrence s.n s.s), d.1=none ∧ e.1=none ∧
    ∃ L ∈ (frame t d).lines, ∃ M ∈ (frame s e).lines, LeafSingleFlatLine.Reaches f (false,L) (true,M) := by
  rcases contact f t s hp ct cs dt ds with h|h
  · obtain ⟨d,e,hd,_,he,L,hl,M,hm,g⟩ := positioned t s f false true triangleCorners h
    exact ⟨d,e,hd,he,L,hl,M,hm,g⟩
  · obtain ⟨e,d,he,_,hd,M,hm,L,hl,g⟩ := positioned s t f true false squareCorners h
    exact ⟨d,e,hd,he,L,hl,M,hm,.symm _ _ g⟩

end
end PolygonDissection.LeafSharedExteriorFrame
#print axioms PolygonDissection.LeafSharedExteriorFrame.contact
#print axioms PolygonDissection.LeafSharedExteriorFrame.shared_line
