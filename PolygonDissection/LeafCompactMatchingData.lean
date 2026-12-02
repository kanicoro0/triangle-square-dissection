import PolygonDissection.LeafActualVD
import PolygonDissection.LeafVDComponentBase
import PolygonDissection.FiniteSemantics

/-! Transfer the SAME actual leaf partner and reversal to a selected
compact input. Only a one-way realization of the indexed input is
used. The leaf equivalence is a local enumeration obligation, not
a geometric realization of arbitrary finite solutions. -/
namespace PolygonDissection.LeafCompactMatching
open scoped BigOperators
open Set ProblemStatement FiniteSemantics LeafTrueEdges LeafActualCongruence
open LeafActualPairing LeafPairTransport LeafSlotPairing
open LeafActualVD LeafVertexProjection
noncomputable section

variable {A X Y : Type*} {Q R : A → Set Plane}
variable (E' : EdgeSystem Q X) (F' : EdgeSystem R Y)
variable (f : A → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' Q i = R i)

abbrev GV := LeafActualVD.V E' F'
def key (x : GV E' F') : Set (GV E' F') × ℕ :=
  ({y | LeafVDComponent.Connected (src E' F' f hf) (dst E' F' f hf) x y},
    LeafVDComponent.rank (src E' F' f hf) (dst E' F' f hf) x)

theorem key_eq_of_reach {x y : GV E' F'}
    (h : LeafVDComponent.Connected (src E' F' f hf) (dst E' F' f hf) x y) :
    key E' F' f hf x = key E' F' f hf y := by
  apply Prod.ext
  · ext z
    exact LeafVDComponent.connected_iff_of_reach _ _ _ h z
  · exact LeafVDComponent.rank_invariant _ _ _ h

theorem slot_reach_key {a b : Slot X Y}
    (h : Reach (Cs E' F' f hf) (Is E' F') a b) :
    key E' F' f hf (vertex E' F' a) = key E' F' f hf (vertex E' F' b) := by
  induction h with
  | refl => rfl
  | @tail c d _ hcd ih =>
    rcases hcd with he | he
    · rw [he]
      apply ih.trans
      apply key_eq_of_reach E' F' f hf
      exact Relation.ReflTransGen.single
        (LeafVDComponent.C_adj _ _ _ _ _ (C_ends E' F' f hf) c)
    · rw [he,I_vertex]
      exact ih

variable {m : Input}

/-- The only leaf-indexing obligations here are the actual leaf
enumeration and endpoint identities. Directions, J and boundary
roots are deliberately absent. -/
structure Indexing (m : Input) where
  vert : V m → GV E' F'
  leaf : FiniteSemantics.E m ≃ Leaf (I E' F')
  endpoint : ∀ i b, vert (m.endpoint (i,b)) =
    vertex E' F' ((leaf i).val,b)

variable (J : Indexing E' F' m)

def componentKey (i : V m) := key E' F' f hf (J.vert i)

variable [Fintype X] [Fintype Y]

/-- Common actual matching and metric equality, independent of any
return restriction. Keep reach as a witness for either outer-only or
full return proofs. -/
theorem matching_data
    (V W : Finset Plane)
    (hQ : ∀ i, IsClosed (Q i)) (hR : ∀ i, IsClosed (R i))
    (htQ : ∀ z ∉ V, ∀ i j k, i ≠ j → z ∈ Q i → z ∈ Q j → z ∈ Q k →
      k = i ∨ k = j)
    (htR : ∀ z ∉ W, ∀ i j k, i ≠ j → z ∈ R i → z ∈ R j → z ∈ R k →
      k = i ∨ k = j) :
    ∃ p : FiniteSemantics.E m → FiniteSemantics.E m,
      ∃ r : FiniteSemantics.E m → Bool,
      (∀ i, p i ≠ i) ∧ Function.Involutive p ∧
      (∀ i, r (p i) = r i) ∧
      (∀ i b, componentKey E' F' f hf J (m.endpoint (i,b)) =
        componentKey E' F' f hf J (m.endpoint (p i,Bool.xor b (r i)))) ∧
      (∀ i b, Reach (Cs E' F' f hf) (Is E' F')
        ((J.leaf i).val,b) ((J.leaf (p i)).val,Bool.xor b (r i))) ∧
      (∀ i, metricLength E' F' (J.leaf i).val =
        metricLength E' F' (J.leaf (p i)).val) := by
  obtain ⟨p0,r0,hfree,hp,hr,hl,ht⟩ :=
    actual_leaf_pairing E' F' V W hQ hR htQ htR f hf
  let p := fun i => J.leaf.symm (p0 (J.leaf i))
  let r := fun i => r0 (J.leaf i)
  have he (i : FiniteSemantics.E m) : J.leaf (p i) = p0 (J.leaf i) :=
    J.leaf.apply_symm_apply _
  refine ⟨p,r,?_,?_,?_,?_,?_,?_⟩
  · intro i h
    apply hfree (J.leaf i)
    rw [← he i,h]
  · intro i
    apply J.leaf.injective
    rw [he,he,hp]
  · intro i
    change r0 (J.leaf (p i)) = r0 (J.leaf i)
    rw [he,hr]
  · intro i b
    unfold componentKey
    rw [J.endpoint,J.endpoint,he]
    exact slot_reach_key E' F' f hf (ht (J.leaf i) b)
  · intro i b
    rw [he]
    exact ht (J.leaf i) b
  · intro i
    rw [he]
    exact (congrArg Real.sqrt (hl (J.leaf i))).symm


end
end PolygonDissection.LeafCompactMatching
