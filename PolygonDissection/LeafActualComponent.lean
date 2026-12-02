import PolygonDissection.LeafActualVD
import PolygonDissection.LeafVDComponent

/-! Apply the tree-core theorem to the actual finite VD component.
A rank-zero condition is local to that component, never to the
entire two-placement graph. -/
namespace PolygonDissection.LeafActualComponent
open Set ProblemStatement LeafTrueEdges LeafActualCongruence
open LeafGeometricPairing LeafActualPairing LeafPairTransport LeafSlotPairing
open LeafActualVD
noncomputable section

variable {A X Y : Type*} {Q R : A → Set Plane}
variable (E : EdgeSystem Q X) (F : EdgeSystem R Y)
variable (f : A → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' Q i = R i)

def rankAt (z : V E F) : ℕ :=
  LeafVDComponent.rank (src E F f hf) (dst E F f hf) z

variable [Finite X] [Finite Y]

theorem rank_zero_has_leaf (a : Slot X Y)
    (h : rankAt E F f hf (vertex E F a) = 0) :
    ∃ b : Slot X Y, Reach (Cs E F f hf) (Is E F) a b ∧ Is E F b = b := by
  classical
  let u := src E F f hf
  let v := dst E F f hf
  let r := vertex E F a
  letI : Fintype (LeafVDComponent.CV u v r) := Fintype.ofFinite _
  letI : Fintype (LeafVDComponent.CE u v r) := Fintype.ofFinite _
  have ht := (LeafVDComponent.rank_zero_iff u v r).mp h
  exact LeafVDComponent.tree_core_has_leaf u v r
    (vertex E F) (edge E F f) (Cs E F f hf) (Is E F)
    (C_ends E F f hf) (I_vertex E F) (I_edge_ne E F f) ht
    a Relation.ReflTransGen.refl

theorem rank_pos_of_return
    (hi : Function.Involutive (Is E F))
    (a b : Leaf (Is E F))
    (hab : Reach (Cs E F f hf) (Is E F) a.val b.val)
    (hne : a ≠ b) (he : vertex E F a.val = vertex E F b.val) :
    0 < rankAt E F f hf (vertex E F a.val) := by
  classical
  let u := src E F f hf
  let v := dst E F f hf
  let r := vertex E F a.val
  letI : Fintype (LeafVDComponent.CV u v r) := Fintype.ofFinite _
  letI : Fintype (LeafVDComponent.CE u v r) := Fintype.ofFinite _
  by_contra hn
  have hz : rankAt E F f hf r = 0 := Nat.eq_zero_of_not_pos hn
  have ht := (LeafVDComponent.rank_zero_iff u v r).mp hz
  have hfree : ∀ d, Cs E F f hf d ≠ d := by
    intro d h
    exact across_free (congrEquiv E F f hf) d.1 (congrArg Prod.fst h)
  exact (LeafVDComponent.tree_pair_distinct u v r
    (vertex E F) (edge E F f) (Cs E F f hf) (Is E F)
    (C_ends E F f hf) (I_vertex E F) (I_edge_ne E F f) ht
    (Cs_involutive E F f hf) hi hfree a b Relation.ReflTransGen.refl hab hne) he

/-- A leafless core based at either endpoint of a true edge cannot
lie in a tree. No orbit length, alternating path, or J is constructed. -/
theorem rank_pos_of_no_leaf (a : Slot X Y)
    (hn : ∀ b, Reach (Cs E F f hf) (Is E F) a b → Is E F b ≠ b) :
    0 < rankAt E F f hf (vertex E F a) := by
  by_contra h
  have hz : rankAt E F f hf (vertex E F a) = 0 := by omega
  obtain ⟨b,hb,hi⟩ := rank_zero_has_leaf E F f hf a hz
  exact hn b hb hi

end
end PolygonDissection.LeafActualComponent
