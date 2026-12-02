import PolygonDissection.ExteriorRunOrder
import PolygonDissection.ExteriorSiteCapacity

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement LeafTrueEdges LeafActualCongruence LeafActualVD
open LeafGeometricPairing LeafActualPairing LeafVertexProjection
open scoped Classical BigOperators
noncomputable section

theorem Forward.middle {a b c : Plane} (h : Forward a b c) (ne : a≠b) :
    b∈segment ℝ a c ∧ b≠c := by
  obtain ⟨k,positive,x,y⟩ := h
  have nz : 0<1+k := by linarith
  refine ⟨⟨k/(1+k),1/(1+k),by positivity,by positivity,by field_simp; ring,?_⟩,?_⟩
  · apply Prod.ext
    · change k/(1+k)*a.1+1/(1+k)*c.1=b.1
      field_simp [nz.ne']; linarith
    · change k/(1+k)*a.2+1/(1+k)*c.2=b.2
      field_simp [nz.ne']; linarith
  · rintro rfl
    rw [sub_self] at x y
    exact ne (Prod.ext (by linarith only [(mul_eq_zero.mp x.symm).resolve_left positive.ne'])
      (by linarith only [(mul_eq_zero.mp y.symm).resolve_left positive.ne']))

/-- A long true edge and a shorter true edge sharing the same initial
ray have different owners, even if the shorter edge is traversed backwards. -/
private theorem swapped {S : Set Plane} {p q : Plane} (h : trueEdge S p q) : trueEdge S q p := by
  rw [trueEdge,segment_symm]
  exact ⟨h.1.symm,h.2.2.1,h.2.1,h.2.2.2.1,fun x hx hc => (h.2.2.2.2 x hx hc).symm⟩

theorem different_owners {A X : Type*} {P : A → Set Plane} (E : EdgeSystem P X)
    {a b c : Plane} (long short : X) (far : sameEnds (E.p long) (E.q long) a c)
    (near : sameEnds (E.p short) (E.q short) a b) (forward : Forward a b c) :
    E.owner long≠E.owner short := by
  have l : trueEdge (P (E.owner long)) a c := by
    rcases far with ⟨h₁,h₂⟩|⟨h₁,h₂⟩ <;> rw [←h₁,←h₂]
    · exact E.edge long
    · exact swapped (E.edge long)
  have s : trueEdge (P (E.owner short)) a b := by
    rcases near with ⟨h₁,h₂⟩|⟨h₁,h₂⟩ <;> rw [←h₁,←h₂]
    · exact E.edge short
    · exact swapped (E.edge short)
  obtain ⟨inside,nb⟩ := forward.middle s.1
  intro eq
  rw [eq] at l
  exact (l.2.2.2.2 _ inside s.2.2.1).elim s.1.symm nb

theorem degree_of_two_incidents {E V : Type*} [Fintype E] (u v : E → V) (z : V)
    (a b : E) (ne : a≠b) (ha : u a=z ∨ v a=z) (hb : u b=z ∨ v b=z) :
    2≤LeafTreeSupport.degree u v z := by
  classical
  let val (e : E) := (if u e=z then 1 else 0)+(if v e=z then 1 else 0)
  have one (i) (h : u i=z ∨ v i=z) : 1≤val i := by
    rcases h with h|h <;> simp [val,h]
  have sub : ∑ e∈({a,b}:Finset E), val e≤∑ e, val e :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun _ _ _ => Nat.zero_le _)
  rw [Finset.sum_pair ne] at sub
  change 2≤∑ e, val e
  have oa := one a ha; have ob := one b hb; omega

/-- Reading two distinct physical owners at a common named end supplies
exactly the degree lower bound required when addRun reuses an old site. -/
theorem slot_degree {A X Y : Type*} [Finite X] [Finite Y] {P Q : A → Set Plane}
    (E : EdgeSystem P X) (G : EdgeSystem Q Y) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' P i=Q i)
    (a b : Slot X Y) (same : vertex E G a=vertex E G b)
    (owners : (label E G f a).1≠(label E G f b).1)
    [Fintype (Edge E G f)] :
    2≤LeafTreeSupport.degree (src E G f hf) (dst E G f hf) (vertex E G a) := by
  let inc (x : Slot X Y) := (C_ends E G f hf x).imp And.left And.left
  apply degree_of_two_incidents _ _ _ (edge E G f a) (edge E G f b)
  · exact fun h => owners (congrArg (fun e : Edge E G f => e.val.1) h)
  · exact (inc a).imp Eq.symm Eq.symm
  · rw [same]; exact (inc b).imp Eq.symm Eq.symm

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.different_owners
#print axioms PolygonDissection.ExteriorZeroLeaves.slot_degree
