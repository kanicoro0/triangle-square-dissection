import PolygonDissection.LeafActualComponent
import PolygonDissection.LeafCompactMatchingData
import PolygonDissection.LeafForestPropagation

/-! The relevant nonforest assertion is a positive rank at a compact
vertex, not simply a cycle somewhere in the actual VD graph.
The triangle-side owner cycles alone suffice: C transports their
wood property to the square. -/
namespace PolygonDissection.LeafCompactForest
open Set ProblemStatement FiniteSemantics LeafActualCongruence
open LeafActualPairing LeafActualVD LeafActualComponent
open LeafPairTransport LeafSlotPairing LeafGeometricPairing
open LeafCompactMatching
noncomputable section

variable {A X Y : Type*} {Q R : A → Set Plane}
variable (E' : EdgeSystem Q X) (F' : EdgeSystem R Y)
variable (f : A → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' Q i = R i)
variable {m : Input} (J : Indexing E' F' m)
variable [Finite X] [Finite Y]

def wood (d : Slot X Y) : Prop :=
  rankAt E' F' f hf (vertex E' F' d) = 0

theorem wood_reach {d e : Slot X Y}
    (h : Reach (Cs E' F' f hf) (Is E' F') d e) :
    wood E' F' f hf d ↔ wood E' F' f hf e := by
  have hk := slot_reach_key E' F' f hf h
  have hr := congrArg Prod.snd hk
  change rankAt E' F' f hf (vertex E' F' d) =
    rankAt E' F' f hf (vertex E' F' e) at hr
  unfold wood
  rw [hr]

/-- Every actual leaf endpoint is represented by a compact vertex,
using the existing leaf equivalence and endpoint equality alone. -/
theorem fixed_slot_wood
    (h : ∀ i : FiniteSemantics.V m, (componentKey E' F' f hf J i).2 = 0)
    (d : Slot X Y) (hd : Is E' F' d = d) :
    wood E' F' f hf d := by
  let a : Leaf (I E' F') := ⟨d.1,(exactLift_fixed (I E' F') d).mp hd⟩
  let i := J.leaf.symm a
  have he : J.leaf i = a := J.leaf.apply_symm_apply a
  have hv := J.endpoint i d.2
  rw [he] at hv
  change J.vert (m.endpoint (i,d.2)) = vertex E' F' d at hv
  have hh := h (m.endpoint (i,d.2))
  change rankAt E' F' f hf (J.vert (m.endpoint (i,d.2))) = 0 at hh
  rwa [hv] at hh

theorem edge_wood_of_fixed
    (hleaf : ∀ d : Slot X Y, Is E' F' d = d → wood E' F' f hf d)
    (a : X ⊕ Y) :
    wood E' F' f hf (a,false) ↔ wood E' F' f hf (a,true) := by
  apply LeafForestPropagation.endpoints_same_wood
    (C E' F' f hf) (I E' F') (revC E' F' f hf) (wood E' F' f hf)
  · intro d
    exact (wood_reach E' F' f hf
      (Relation.ReflTransGen.single (Or.inl rfl) :
        Reach (Cs E' F' f hf) (Is E' F') d (Cs E' F' f hf d))).symm
  · intro d
    exact (wood_reach E' F' f hf
      (Relation.ReflTransGen.single (Or.inr rfl) :
        Reach (Cs E' F' f hf) (Is E' F') d (Is E' F' d))).symm
  · exact rank_zero_has_leaf E' F' f hf
  · exact hleaf

/-- This is the only owner traversal premise. It is supplied by
LeafTrueCycle.owner_propagate on rawEdges restricted to real owners.
No traversal on the square is needed. -/
theorem all_wood_of_fixed
    (hleaf : ∀ d : Slot X Y, Is E' F' d = d → wood E' F' f hf d)
    (hcycle : ∀ P : X → Prop,
      (∀ a b, E'.owner a = E'.owner b → E'.q a = E'.p b → P a → P b) →
      ∀ a b, E'.owner a = E'.owner b → P a → P b)
    (hseed : ∀ x : X, ∃ a : X, E'.owner a = E'.owner x ∧
      I E' F' (Sum.inl a) = Sum.inl a) :
    ∀ z : LeafActualVD.V E' F', rankAt E' F' f hf z = 0 := by
  let P : X → Prop := fun x => wood E' F' f hf (Sum.inl x,false)
  have hp : ∀ x, P x := by
    intro x
    obtain ⟨a,ho,ha⟩ := hseed x
    refine hcycle P ?_ a x ho ?_
    · intro b c _ he hb
      have hh := (edge_wood_of_fixed E' F' f hf hleaf (Sum.inl b)).mp hb
      have hv : vertex E' F' (Sum.inl b,true) =
          vertex E' F' (Sum.inl c,false) := by
        apply Subtype.ext
        exact Prod.ext rfl he
      change rankAt E' F' f hf (vertex E' F' (Sum.inl b,true)) = 0 at hh
      change rankAt E' F' f hf (vertex E' F' (Sum.inl c,false)) = 0
      rwa [hv] at hh
    · exact hleaf (Sum.inl a,false)
        ((exactLift_fixed (I E' F') (Sum.inl a,false)).mpr ha)
  have hT (x : X) (b : Bool) : wood E' F' f hf (Sum.inl x,b) := by
    cases b
    · exact hp x
    · exact (edge_wood_of_fixed E' F' f hf hleaf (Sum.inl x)).mp (hp x)
  have hall (d : Slot X Y) : wood E' F' f hf d := by
    rcases d with ⟨a,b⟩
    cases a with
    | inl x => exact hT x b
    | inr y =>
      let d : Slot X Y := (Sum.inr y,b)
      have hc : wood E' F' f hf (Cs E' F' f hf d) := by
        change wood E' F' f hf
          (Sum.inl ((congrEquiv E' F' f hf).symm y),_)
        exact hT _ _
      exact (wood_reach E' F' f hf
        (Relation.ReflTransGen.single (Or.inl rfl) :
          Reach (Cs E' F' f hf) (Is E' F') d (Cs E' F' f hf d))).mpr hc
  rintro ⟨z,d,rfl⟩
  exact hall d

theorem edge_wood_iff
    (h : ∀ i : FiniteSemantics.V m, (componentKey E' F' f hf J i).2 = 0)
    (a : X ⊕ Y) :
    wood E' F' f hf (a,false) ↔ wood E' F' f hf (a,true) :=
  edge_wood_of_fixed E' F' f hf (fixed_slot_wood E' F' f hf J h) a

/-- This is the only owner traversal premise. It is supplied by
LeafTrueCycle.owner_propagate on rawEdges restricted to real owners.
No traversal on the square is needed. -/
theorem all_actual_wood
    (h : ∀ i : FiniteSemantics.V m, (componentKey E' F' f hf J i).2 = 0)
    (hcycle : ∀ P : X → Prop,
      (∀ a b, E'.owner a = E'.owner b → E'.q a = E'.p b → P a → P b) →
      ∀ a b, E'.owner a = E'.owner b → P a → P b)
    (hseed : ∀ x : X, ∃ a : X, E'.owner a = E'.owner x ∧
      I E' F' (Sum.inl a) = Sum.inl a) :
    ∀ z : LeafActualVD.V E' F', rankAt E' F' f hf z = 0 :=
  all_wood_of_fixed E' F' f hf (fixed_slot_wood E' F' f hf J h) hcycle hseed

/-- A global nonforest theorem now yields exactly the compact
positive-rank witness, without excluding neutral-only cycles one
by one. The two-block and capacity consumers use the same result. -/
theorem compact_positive
    (hcycle : ∀ P : X → Prop,
      (∀ a b, E'.owner a = E'.owner b → E'.q a = E'.p b → P a → P b) →
      ∀ a b, E'.owner a = E'.owner b → P a → P b)
    (hseed : ∀ x : X, ∃ a : X, E'.owner a = E'.owner x ∧
      I E' F' (Sum.inl a) = Sum.inl a)
    (hn : ¬ ∀ z : LeafActualVD.V E' F', rankAt E' F' f hf z = 0) :
    ∃ i : FiniteSemantics.V m, 0 < (componentKey E' F' f hf J i).2 := by
  classical
  by_contra h
  apply hn
  apply all_actual_wood E' F' f hf J _ hcycle hseed
  intro i
  by_contra hi
  exact h ⟨i,by omega⟩

/-- For the weaker component routes it is sufficient that the
compact vertex map meets the component of every actual leaf
endpoint. Neither enumeration nor an exact leaf partner is
needed. In particular exact endpoint coverage implies this. -/
theorem compact_positive_of_cover
    (jv : FiniteSemantics.V m → LeafActualVD.V E' F')
    (hcover : ∀ d : Slot X Y, Is E' F' d = d →
      ∃ i, key E' F' f hf (jv i) =
        key E' F' f hf (vertex E' F' d))
    (hcycle : ∀ P : X → Prop,
      (∀ a b, E'.owner a = E'.owner b → E'.q a = E'.p b → P a → P b) →
      ∀ a b, E'.owner a = E'.owner b → P a → P b)
    (hseed : ∀ x : X, ∃ a : X, E'.owner a = E'.owner x ∧
      I E' F' (Sum.inl a) = Sum.inl a)
    (hn : ¬ ∀ z : LeafActualVD.V E' F', rankAt E' F' f hf z = 0) :
    ∃ i, 0 < (key E' F' f hf (jv i)).2 := by
  classical
  by_contra h
  apply hn
  apply all_wood_of_fixed E' F' f hf _ hcycle hseed
  intro d hd
  obtain ⟨i,hi⟩ := hcover d hd
  have hz : (key E' F' f hf (jv i)).2 = 0 := by
    by_contra hz
    exact h ⟨i,by omega⟩
  have he := congrArg Prod.snd hi
  unfold wood
  exact he.symm.trans hz

/-- Point coverage, on the two tagged placements, suffices for
the previous component coverage lemma. No finite leaf index is
used. The premises are exactly the two side applications of
LeafUnselectedReal.unmatched_endpoints after the local I test. -/
theorem fixed_cover_of_points
    (jv : FiniteSemantics.V m → LeafActualVD.V E' F')
    (hT : ∀ x : X, I E' F' (Sum.inl x) = Sum.inl x →
      (∃ i, (jv i).val = (false,E'.p x)) ∧
      (∃ i, (jv i).val = (false,E'.q x)))
    (hS : ∀ y : Y, I E' F' (Sum.inr y) = Sum.inr y →
      (∃ i, (jv i).val = (true,F'.p y)) ∧
      (∃ i, (jv i).val = (true,F'.q y))) :
    ∀ d : Slot X Y, Is E' F' d = d →
      ∃ i, key E' F' f hf (jv i) =
        key E' F' f hf (vertex E' F' d) := by
  rintro ⟨a,b⟩ hd
  have ha := (exactLift_fixed (I E' F') (a,b)).mp hd
  have hv : ∃ i, (jv i).val = (vertex E' F' (a,b)).val := by
    cases a with
    | inl x =>
      obtain ⟨hp,hq⟩ := hT x ha
      cases b
      · exact hp
      · exact hq
    | inr y =>
      obtain ⟨hp,hq⟩ := hS y ha
      cases b
      · exact hp
      · exact hq
  obtain ⟨i,hi⟩ := hv
  exact ⟨i,congrArg (key E' F' f hf) (Subtype.ext hi)⟩

end
end PolygonDissection.LeafCompactForest
