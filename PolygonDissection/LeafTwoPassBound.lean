import PolygonDissection.LeafUnmarkedSixty
import PolygonDissection.LeafBoundaryBranchCount
import PolygonDissection.LeafTwoExceptionalLines

/-! Three internal flat passes would leave only pairs and sole corners.
The three 60-degree triangle corners cannot be matched by at most two
split square corners. This route needs no component tree or candidate. -/
namespace PolygonDissection.LeafTwoPassBound
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile CellOwnerWitness
open CellKernelCount CellKernelMarking CellAngularFiber LeafSharedRawSurplus SharedFrameLayout
open LeafFrameInventory LeafFrameRows FramePointScores LeafUnmarkedSixty LeafSingleFlatLine
open Role
open scoped BigOperators Classical
noncomputable section

private theorem absent {X : Type*} [Fintype X] {r : X → Role} {k : Role} (z : count r k=0)
    (p : X) : r p≠k := by
  intro eq
  have pos : 0<Nat.card {v // r v=k} := Nat.card_pos_iff.mpr ⟨⟨⟨p,eq⟩⟩,inferInstance⟩
  exact (Nat.ne_of_gt pos) z

private theorem indicator {X : Type*} [Fintype X] (r : X → Role) (k : Role) :
    (∑ p, if r p=k then (1:ℤ) else 0)=count r k := by
  rw [count,Nat.card_eq_fintype_card,Fintype.card_subtype,Finset.card_filter]
  push_cast
  simp only [Nat.cast_ite,Nat.cast_one,Nat.cast_zero]

set_option maxHeartbeats 800000 in
private theorem low_profile {B : Option (Fin 3) → Set Plane} (w : Raw B) (C : Finset Plane)
    (b : Bool) (f : Fin 3 → RigidMotion) (cl : ∀ i, IsClosed (B i))
    (reg : ∀ i, closure (interior (B i))=B i)
    (dis : Pairwise (fun i j => Disjoint (interior (B i)) (interior (B j))))
    (orig : ∀ p∈C, b=true ∨ degree w.data p=2)
    (grid : ∀ p (d : Fiber w.data p), d.val.1=none → units w d=if p∈C then if b then 9 else 10 else 6)
    (nc : count (role w C) center=0) (nr : count (role w C) reflex=0)
    (nt : count (role w C) triple=0) (nd : count (role w C) doublePort=0)
    (p : ↥w.vertices) [Fintype (Fiber w.data p.val)] :
    if b then value w b f p.val ≤ (if role w C p=split then 1 else 0)
    else value w b f p.val = (if role w C p=sole then 1 else 0) := by
  obtain ⟨pos,sum⟩ := total w p.property cl reg dis
  by_cases out : onExterior w.data p.val
  · obtain ⟨d,hd,he⟩ := out
    let a : Fiber w.data p.val := ⟨d,hd⟩
    have ho : onExterior w.data p.val := ⟨d,hd,he⟩
    apply outer w b f C p a he pos sum _ (grid _ a he) (orig _)
    have bound := portCap w _ ho
    have h := exterior_ports w.data _ d hd he
    by_contra! big
    have two : ports w.data p.val=2 := by omega
    by_cases c : p.val∈C
    · exact absent nt p (by simp [role,ho,c,two,outerRole])
    · exact absent nd p (by simp [role,ho,c,two,outerRole])
  · have zero := inner w b f p out pos sum (by
      intro deg
      by_contra! no
      have noflat : ¬∃ d : Fiber w.data p.val, sectorAngle w.data p.val d=Real.pi :=
        fun ⟨d,h⟩ => no d ((six w d).mpr h)
      by_cases hr : ∃ d : Fiber w.data p.val, Real.pi<sectorAngle w.data p.val d
      · exact absent nr p (by simp only [role,out,if_false,deg,if_true,innerType,noflat,hr])
      · exact absent nc p (by simp only [role,out,if_false,deg,if_true,innerType,noflat,hr]))
    rw [zero]
    have n : role w C p≠sole ∧ role w C p≠split := by
      simp only [role,out,if_false]
      unfold innerType; split_ifs <;> decide
    cases b <;> simp [n]

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i)=triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))

include hp ct cs dt ds in
theorem actual_bound : Nat.card (Pass t triangleCorners ⊕ Pass s squareCorners) ≤ 2 := by
  classical
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  obtain ⟨tf,sf⟩ := LeafActualPassCount.actual_counts f t s hp ct cs dt ds
  rw [Nat.card_sum,tf,sf]
  by_contra! big
  obtain ⟨three,_,t3,edge,ts,_,ss,si⟩ := actual f t s hp ct cs dt
  obtain ⟨sp,_,_,sb⟩ := counts s squareCorners (square_corner_raw s)
  have bd := LeafBoundaryBranchCount.two s (show 0 < bCount s.data s.vertices by omega)
  have tc0 : count (role t triangleCorners) center=0 := by omega
  have tr0 : count (role t triangleCorners) reflex=0 := by omega
  have td0 : count (role t triangleCorners) doublePort=0 := by omega
  have sc0 : count (role s squareCorners) center=0 := by omega
  have sr0 : count (role s squareCorners) reflex=0 := by omega
  have s3 : count (role s squareCorners) triple=0 := by omega
  have sd0 : count (role s squareCorners) doublePort=0 := by omega
  have spl : count (role s squareCorners) split≤2 := by omega
  have hq (i) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨tc,tr,_,td⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,sd⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have tv := low_profile t triangleCorners false f tc tr td
    (fun p h => Or.inr (triangle_corner_profile t hp ct dt f cs p h).1)
    (fun p d he => by simp only [units,triangle_exterior_angle t p d he,Bool.false_eq_true,if_false]
                      exact mul_div_cancel_right₀ _ (by positivity)) tc0 tr0 t3 td0
  have sv := low_profile s squareCorners true f sc sr sd (fun _ _ => Or.inl rfl)
    (fun p d he => by simp only [units,square_exterior_angle s p d he,if_true]
                      exact mul_div_cancel_right₀ _ (by positivity)) sc0 sr0 s3 sd0
  let funG : SharedFrameSector.Kind × SharedFrameSector.Marks → ℤ := fun x => (score x).2.2
  have eq := global t s f (fun _ => rfl) tc tr sc sr Set.univ ∅ funG
  let j : Score →+ ℤ := (AddMonoidHom.snd _ _).comp (AddMonoidHom.snd _ _)
  have rewrite_sum {B : Option (Fin 3) → Set Plane} (w : Raw B) (b : Bool)
      [∀ p : Plane, Fintype (Fiber w.data p)] :
      (∑ p : ↥w.vertices, value w b f p.val) =
      ∑ p ∈ w.vertices, ∑ d ∈ LeafAngleDemand.trueSectors w.data p, funG (readSector w b f Set.univ ∅ d.val) := by
    rw [Finset.sum_coe_sort_eq_attach,Finset.sum_attach w.vertices (fun p => value w b f p)]
    apply Finset.sum_congr rfl
    intro p _
    exact map_sum j _ _
  have eq' := (rewrite_sum t false).trans (eq.trans (rewrite_sum s true).symm)
  have tCount := Finset.sum_congr (rfl : (Finset.univ : Finset ↥t.vertices)=_) (fun p _ => tv p)
  have sCount := Finset.sum_le_sum (s:=Finset.univ) (fun (p : ↥s.vertices) _ => sv p)
  change (∑ p : ↥t.vertices, value t false f p.val) = ∑ p, (if role t triangleCorners p=sole then (1:ℤ) else 0) at tCount
  change (∑ p : ↥s.vertices, value s true f p.val) ≤ ∑ p, (if role s squareCorners p=split then (1:ℤ) else 0) at sCount
  rw [indicator,three] at tCount
  rw [indicator] at sCount
  omega

end
end PolygonDissection.LeafTwoPassBound
#print axioms PolygonDissection.LeafTwoPassBound.actual_bound
