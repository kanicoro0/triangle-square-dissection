import PolygonDissection.LeafFrameRows

namespace PolygonDissection.LeafFrameRows
open Set ProblemStatement LeafRawPlacement CellOwnerWitness CellKernelCount CellKernelMarking
open CellAngularFiber LeafAngleDemand LeafAngleSupply LeafSharedRawSurplus SharedFrameLayout
open LeafFrameInventory LeafUnorientedFrame FramePointScores SharedFrameSector
open scoped Classical BigOperators
noncomputable section
variable {B : Option (Fin 3) → Set Plane}

set_option maxHeartbeats 600000 in
theorem exterior (w : Raw B) (C : Finset Plane) (side : Bool) (f : Fin 3 → RigidMotion)
    (tri sq : Set (Bool × Frame)) (p : ↥w.vertices) [Fintype (Fiber w.data p.val)]
    (a : Fiber w.data p.val) (ext : a.val.1=none)
    (pos : ∀ d : Fiber w.data p.val, 0<units w d) (sum : ∑ d : Fiber w.data p.val, units w d=12)
    (grid : units w a=if p.val∈C then if side then 9 else 10 else 6)
    (original : p.val∈C → side=true ∨ degree w.data p.val=2)
    (own : p.val∈C → (if side then (label w side f tri sq a).square else (label w side f tri sq a).tri)=true)
    (other : ∀ d : Fiber w.data p.val, ccw w.data p.val d=a ∨ ccw w.data p.val a=d →
      (if side then (label w side f tri sq d).tri else (label w side f tri sq d).square)=false) :
    Bounded side (role w C p) (row w side f tri sq p.val) := by
  have ho : onExterior w.data p.val := ⟨a.val,a.property,ext⟩
  have lo := degree_ge_two w.data p.val a.val a.property
  have cap := portCap w p.val ho
  have ports := exterior_ports w.data p.val a.val a.property ext
  let corner := decide (p.val∈C)
  have atCorner : corner=true ↔ p.val∈C := decide_eq_true_iff
  have value : units w a=if corner then if side then 9 else 10 else 6 := by simpa [corner] using grid
  have roleEq : role w C p=outerRole corner (degree w.data p.val-2) := by simp [role,ho,corner,ports]
  rw [roleEq]
  rcases (show degree w.data p.val=2 ∨ degree w.data p.val=3 ∨ degree w.data p.val=4 by omega) with h|h|h
  · obtain ⟨e,z,step⟩ := LeafFrameContact.order w a h (by decide)
    have he : e 0=a := z
    have edge : (e 0).val.1=none := he ▸ ext
    rw [outside_row w side f tri sq (n:=1) e edge,Fin.sum_univ_one,h]
    have s := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_two,he,value] at s
    have lv : units w (e 1)=if corner then if side then 3 else 2 else 6 := by
      cases hc : corner <;> cases hb : side <;> simp only [hc,hb,Bool.false_eq_true,if_false,if_true] at s ⊢ <;> linarith only [s]
    have same : label w side f tri sq (e 1)=label w side f tri sq a :=
      congrArg (fun q => marks f tri sq (side,q)) (across_two w _ h (e 1) a)
    have foreign := other (e 1) (Or.inr (he ▸ step 0))
    change Bounded side (outerRole corner 0) (weight (units w (e 1)) _)
    rw [lv]
    cases hc : corner
    · cases side <;> simp [weight,FramePointScores.Bounded,outerRole,convexity,triangleRight,triangleJoint,squareRight,squareJoint]
    · have originalMark := own (atCorner.mp hc)
      rw [← same] at originalMark
      exact sole_point side true _ originalMark foreign
  · obtain ⟨e,z,step⟩ := LeafFrameContact.order w a h (by decide)
    have he : e 0=a := z
    have edge : (e 0).val.1=none := he ▸ ext
    rw [outside_row w side f tri sq (n:=2) e edge,Fin.sum_univ_two,h]
    have s := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_three,he,value] at s
    have fl := other (e 1) (Or.inr (he ▸ step 0))
    have fr := other (e 2) (Or.inl ((step 2).trans he))
    change Bounded side (outerRole corner 1)
      (weight (units w (e 1)) (label w side f tri sq (e 1))+
       weight (units w (e 2)) (label w side f tri sq (e 2)))
    cases hc : corner
    · have flat : sectorAngle w.data p.val a=Real.pi := (six w a).mp (by simpa [hc] using value)
      have same := across_flat w p.val h a (e 1) (e 2) flat
        (by rw [← he]; exact e.injective.ne (by decide)) (by rw [← he]; exact e.injective.ne (by decide))
      have me : label w side f tri sq (e 1)=label w side f tri sq (e 2) := congrArg (fun q => marks f tri sq (side,q)) same
      rw [me]
      apply half_point side .port _ _ _ (pos _) (pos _) (by simp [hc] at s; linarith)
      exact Or.inr ⟨rfl,fun hside => by simpa [hside] using fr⟩
    · have b := (original (atCorner.mp hc)).resolve_right (by omega)
      subst side
      exact square_split _ _ _ _ (by simp [hc] at s; linarith) (pos _) (pos _) fl fr
  · obtain ⟨e,z,step⟩ := LeafFrameContact.order w a h (by decide)
    have he : e 0=a := z
    have edge : (e 0).val.1=none := he ▸ ext
    rw [outside_row w side f tri sq (n:=3) e edge,Fin.sum_univ_three,h]
    have s := (e.sum_comp (units w)).trans sum
    rw [Fin.sum_univ_four,he,value] at s
    have atEnd (hc : corner=true) := (original (atCorner.mp hc)).resolve_right (by omega)
    have fl := other (e 1) (Or.inr (he ▸ step 0))
    have fr := other (e 3) (Or.inl ((step 3).trans he))
    have angle : units w (e 1)+units w (e 2)+units w (e 3)=if corner then 3 else 6 := by
      cases hc : corner
      · simp [hc] at s ⊢; linarith only [s]
      · simp [hc,atEnd hc] at s ⊢; linarith only [s]
    have bound := exterior_three side corner _ _ _ (label w side f tri sq (e 1)) (label w side f tri sq (e 2)) (label w side f tri sq (e 3)) (pos (e 1)) (pos (e 2)) (pos (e 3)) angle atEnd
      (fun b => by simpa [b] using fl) (fun b => by simpa [b] using fr)
    cases hc : corner <;> simpa [hc,outerRole,add_assoc] using bound

end
end PolygonDissection.LeafFrameRows
#print axioms PolygonDissection.LeafFrameRows.exterior
