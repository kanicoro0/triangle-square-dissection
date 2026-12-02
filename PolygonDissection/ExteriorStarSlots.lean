import PolygonDissection.ExteriorEndpointDegree

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement LeafTrueEdges LeafActualCongruence LeafActualVD
open LeafActualPairing LeafGeometricPairing LeafVertexProjection
noncomputable section
variable {A X Y : Type*} [Finite X] [Finite Y] {P Q : A → Set Plane}
variable (E : EdgeSystem P X) (G : EdgeSystem Q Y) (f : A → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' P i=Q i)
local notation "U" => X ⊕ Y
local notation "V" => LeafActualVD.V E G

private theorem chord_owners (a b : U) (same : placement a=placement b)
    (ha hb : Bool) {x y z : Plane}
    (long : sameEnds (p E G a) (q E G a) x z)
    (short : sameEnds (p E G b) (q E G b) x y) (fw : Forward x y z) :
    (label E G f (a,ha)).1 ≠ (label E G f (b,hb)).1 := by
  cases a with
  | inl a =>
    cases b with
    | inl b => exact different_owners E a b long short fw
    | inr b => contradiction
  | inr a =>
    cases b with
    | inl b => contradiction
    | inr b => exact different_owners G a b long short fw

/-- Both outer ends of a single pass qualify for old-site reuse, even
when an end coincides with the endpoint of a previously inserted run. -/
theorem star_degrees [Fintype (Edge E G f)] (a b c : U) (x y z : V)
    (a0 : vertex E G (a,false)=x) (a1 : vertex E G (a,true)=z)
    (b0 : vertex E G (b,false)=y) (b1 : vertex E G (b,true)=x)
    (c0 : vertex E G (c,false)=z) (c1 : vertex E G (c,true)=y)
    (fw : Forward x.val.2 y.val.2 z.val.2) :
    2 ≤ LeafTreeSupport.degree (src E G f hf) (dst E G f hf) x ∧
    2 ≤ LeafTreeSupport.degree (src E G f hf) (dst E G f hf) z := by
  let coord (u : ↥V) := u.val.2
  let tag (u : ↥V) := u.val.1
  have ab : placement a=placement b := congrArg tag (a0.trans b1.symm)
  have ac : placement a=placement c := congrArg tag (a1.trans c0.symm)
  have ap : p E G a=x.val.2 := congrArg coord a0
  have aq : q E G a=z.val.2 := congrArg coord a1
  have bp : p E G b=y.val.2 := congrArg coord b0
  have bq : q E G b=x.val.2 := congrArg coord b1
  have cp : p E G c=z.val.2 := congrArg coord c0
  have cq : q E G c=y.val.2 := congrArg coord c1
  constructor
  · rw [←a0]
    exact slot_degree E G f hf _ _ (a0.trans b1.symm)
      (chord_owners E G f a b ab false true (Or.inl ⟨ap,aq⟩) (Or.inr ⟨bp,bq⟩) fw)
  · rw [←a1]
    exact slot_degree E G f hf _ _ (a1.trans c0.symm)
      (chord_owners E G f a c ac true false (Or.inr ⟨ap,aq⟩) (Or.inl ⟨cp,cq⟩) fw.reverse)
end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.star_degrees
