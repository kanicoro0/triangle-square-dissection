import PolygonDissection.LeafActualNonforest
import PolygonDissection.LeafTwoOwnerSupport
import PolygonDissection.LeafRigidFiniteOrder

namespace PolygonDissection.LeafActualRelativeOrder
open ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces LeafVDAngleBalance
open LeafActualNonforest LeafActualVD LeafRealAngleFiber
open scoped BigOperators Classical
noncomputable section
variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

private theorem order_of_balanced {G : Type*} [AddCommGroup G]
    [Fintype (Edge (piecesOnly t.edges) (piecesOnly s.edges) f)]
    (y : Edge (piecesOnly t.edges) (piecesOnly s.edges) f → G) (e) (nonzero : y e ≠ 0)
    (a b : A) (two : ∀ j, y j ≠ 0 → j.val.1 = a ∨ j.val.1 = b)
    (vertexSum : ∀ x, (∑ j, ((if src _ _ f (fun _ => rfl) j = x then y j else 0) -
      if dst _ _ f (fun _ => rfl) j = x then y j else 0)) = 0)
    (ownerSum : ∀ k, (∑ j, if j.val.1 = k then y j else 0) = 0) :
    IsOfFinOrder ((f a).toEquiv.trans (f b).toEquiv.symm) := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let u := src et es f (fun _ => rfl)
  let v := dst et es f (fun _ => rfl)
  have out (j : Edge et es f) : (∑ i, if i.val.2 = j.val.2 then y i else 0) = 0 := by
    have hu (i : Edge et es f) : u i = u j ↔ i.val.2 = j.val.2 :=
      ⟨fun h => congrArg (fun x => x.val.2) h,fun h => Subtype.ext (Prod.ext rfl h)⟩
    have hv (i : Edge et es f) : v i ≠ u j := fun h => Bool.noConfusion (congrArg (fun x => x.val.1) h)
    have h := vertexSum (u j)
    change (∑ i, ((if u i = u j then y i else 0) - if v i = u j then y i else 0)) = 0 at h
    simpa only [hu,hv,if_false,sub_zero] using h
  have inc (j : Edge et es f) : (∑ i, if (f i.val.1).toEquiv i.val.2 = (f j.val.1).toEquiv j.val.2 then y i else 0) = 0 := by
    have hv (i : Edge et es f) : v i = v j ↔ (f i.val.1).toEquiv i.val.2 = (f j.val.1).toEquiv j.val.2 :=
      ⟨fun h => congrArg (fun x => x.val.2) h,fun h => Subtype.ext (Prod.ext rfl h)⟩
    have hu (i : Edge et es f) : u i ≠ v j := fun h => Bool.noConfusion (congrArg (fun x => x.val.1) h)
    have h := vertexSum (v j)
    change (∑ i, ((if u i = v j then y i else 0) - if v i = v j then y i else 0)) = 0 at h
    simpa only [hu,hv,if_false,zero_sub,Finset.sum_neg_distrib,neg_eq_zero] using h
  obtain ⟨S,size,inv⟩ := LeafTwoOwnerSupport.invariant_support
    (fun i : Edge et es f => i.val.2) (fun i => i.val.1) (fun i => (f i).toEquiv)
    (fun _ _ h => Subtype.ext h) y e nonzero a b two out inc ownerSum
  let motion : RigidMotion := ⟨(f a).toEquiv.trans (f b).toEquiv.symm,by
    intro x y
    exact ((LeafRigidCorners.inverseMotion (f b)).preserves _ _).trans ((f a).preserves x y)⟩
  exact LeafRigidFiniteOrder.finite_order motion S size inv

/-- If all owners except two have rational corner angles, their relative
motion has finite order as a motion of the entire plane. -/
theorem order_of_rational_elsewhere (kernel : ColoredKernel f t s) (a b : A)
    (rational : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      c.val.1 ≠ a → c.val.1 ≠ b → ∃ q : ℚ, realAngle t.data t.cornerEquivalence c = q) :
    IsOfFinOrder ((f a).toEquiv.trans (f b).toEquiv.symm) := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let u := src et es f (fun _ => rfl)
  let v := dst et es f (fun _ => rfl)
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  letI : Fintype (Edge et es f) := Fintype.ofFinite _
  obtain ⟨y,e,he,⟨vertexSum,ownerSum⟩,kill⟩ := kernel
  apply order_of_balanced f t s y e (by rw [he]; decide) a b _ vertexSum ownerSum
  intro j hn
  by_contra! none
  exact hn (kill j (rational (c j) none.1 none.2))

include s in
/-- Under infinite relative order, any additive group containing the unit
and the other owners' centered angles contains *all* centered angles. -/
theorem angle_subgroup (a b : A) (infOrder : ¬ IsOfFinOrder ((f a).toEquiv.trans (f b).toEquiv.symm))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (H : AddSubgroup ℝ) (unit : 1 ∈ H)
    (others : ∀ j : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      j.val.1 ≠ a → j.val.1 ≠ b → realAngle t.data t.cornerEquivalence j - 6 ∈ H) :
    ∀ j : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle t.data t.cornerEquivalence j - 6 ∈ H := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  let c := Tcorner et es f (fun _ => rfl) t.piece_start
  let w := fun j => realAngle t.data t.cornerEquivalence (c j) - 6
  let u := src et es f (fun _ => rfl)
  let v := dst et es f (fun _ => rfl)
  letI : Fintype (Edge et es f) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber t.data p) := Fintype.ofFinite _
  letI : Fintype (RealCorner (Q := withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (raw t.data t.cornerEquivalence) (raw_injective t.data t.cornerEquivalence)
  have hq (i : A) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro x y; rw [one_mul]; exact (f i).preserves x y
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ LeafRawTargetProfile.unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have flow := LeafRawDemand.realize f t s hp ct cs dt ds (t.angles_congruent s tc tr sc sr f (fun _ => rfl))
  let proj := QuotientAddGroup.mk' H
  have ker (x : ℝ) : proj x = 0 ↔ x ∈ H := QuotientAddGroup.eq_zero_iff _
  have killInt (k : ℤ) : proj k = 0 := (ker _).mpr (by simpa using H.zsmul_mem unit k)
  intro j
  by_contra no
  apply infOrder
  let e := c.symm j
  have nonzero : proj (w e) ≠ 0 := by
    intro h
    apply no
    simpa [w,e] using (ker _).mp h
  apply order_of_balanced f t s (fun i => proj (w i)) e nonzero a b
  · intro i hn
    by_contra! neither
    exact hn ((ker _).mpr (others (c i) neither.1 neither.2))
  · intro x
    have h : LeafComponentBalance.demand u v w x = (LeafRawDemand.actualBudget t s x : ℝ) := flow x
    unfold LeafComponentBalance.demand at h
    simpa only [map_sum,map_sub,apply_ite proj,map_zero,killInt] using congrArg proj h
  · intro k
    obtain ⟨z,hz⟩ := LeafOwnerAnglePeriod.intrinsic_period t k
    have h : (∑ j, if j.val.1 = k then w j else 0) = (z:ℝ) := by
      rw [← hz,← c.sum_comp]
      rfl
    simpa only [map_sum,apply_ite proj,map_zero,killInt] using congrArg proj h

end
end PolygonDissection.LeafActualRelativeOrder
#print axioms PolygonDissection.LeafActualRelativeOrder.order_of_rational_elsewhere
#print axioms PolygonDissection.LeafActualRelativeOrder.angle_subgroup
