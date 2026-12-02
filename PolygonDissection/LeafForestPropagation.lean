import PolygonDissection.LeafSlotPairing

/-! The geometric nonforest proof uses only two facts about a slot's
component: rank-zero is preserved along slot reach, and a rank-zero
core reaches a leaf. If all leaf endpoints lie in trees, the two
endpoints of every actual true edge have the same tree attribute. -/
namespace PolygonDissection.LeafForestPropagation
open LeafPairTransport LeafSlotPairing
noncomputable section

variable {X : Type*} (C I : X → X) (rev : X → Bool)

abbrev Cs := lift C rev
abbrev Is := lift I (exactReverse I)

theorem lift_leaf_reach (a : X) (b : Bool)
    (h : ∃ z, Reach C I a z ∧ I z = z) :
    ∃ d : X × Bool, Reach (Cs C rev) (Is I) (a,b) d ∧ Is I d = d := by
  obtain ⟨z,hz,hfix⟩ := h
  obtain ⟨d,hd,hreach⟩ := lift_reach C I (Cs C rev) (Is I)
    Prod.fst (fun _ => rfl) (fun _ => rfl) (a,b) hz
  refine ⟨d,hreach,(exactLift_fixed I d).mpr ?_⟩
  change d.1 = z at hd
  rw [hd]
  exact hfix

theorem project_leaf_reach (d : X × Bool)
    (h : ∃ e, Reach (Cs C rev) (Is I) d e ∧ Is I e = e) :
    ∃ z, Reach C I d.1 z ∧ I z = z := by
  obtain ⟨e,he,hfix⟩ := h
  exact ⟨e.1,map_reach C I (Cs C rev) (Is I)
    Prod.fst (fun _ => rfl) (fun _ => rfl) he,
    (exactLift_fixed I e).mp hfix⟩

variable (wood : X × Bool → Prop)

/-- If every actual leaf endpoint has rank zero, then membership in a
tree is equivalent to the base C/I component containing a leaf.
No classification of leafless orbits is needed. -/
theorem wood_iff_leaf_component
    (hC : ∀ d, wood (Cs C rev d) ↔ wood d)
    (hI : ∀ d, wood (Is I d) ↔ wood d)
    (hwood : ∀ d, wood d →
      ∃ e, Reach (Cs C rev) (Is I) d e ∧ Is I e = e)
    (hleaf : ∀ d, Is I d = d → wood d)
    (a : X) (b : Bool) :
    wood (a,b) ↔ ∃ z, Reach C I a z ∧ I z = z := by
  constructor
  · intro h
    exact project_leaf_reach C I rev (a,b) (hwood _ h)
  · intro h
    obtain ⟨d,hd,hfix⟩ := lift_leaf_reach C I rev a b h
    have he := reach_invariant (Cs C rev) (Is I) wood
      (fun d => propext (hC d)) (fun d => propext (hI d)) hd
    rw [← he]
    exact hleaf d hfix

theorem endpoints_same_wood
    (hC : ∀ d, wood (Cs C rev d) ↔ wood d)
    (hI : ∀ d, wood (Is I d) ↔ wood d)
    (hwood : ∀ d, wood d →
      ∃ e, Reach (Cs C rev) (Is I) d e ∧ Is I e = e)
    (hleaf : ∀ d, Is I d = d → wood d)
    (a : X) : wood (a,false) ↔ wood (a,true) :=
  (wood_iff_leaf_component C I rev wood hC hI hwood hleaf a false).trans
    (wood_iff_leaf_component C I rev wood hC hI hwood hleaf a true).symm

/-- Transport along a piece's true-corner adjacency. The graph may be
represented by any connected vertex witness; no specific cycle order
has to be reconstructed in the forest proof. -/
theorem all_wood_of_connected {A : Type*}
    (adj : A → A → Prop) (W : A → Prop) (r : A)
    (hconn : ∀ a, Relation.ReflTransGen adj r a)
    (hinv : ∀ a b, adj a b → (W a ↔ W b))
    (hr : W r) : ∀ a, W a := by
  intro a
  have h := hconn a
  induction h with
  | refl => exact hr
  | tail _ hab ih => exact (hinv _ _ hab).mp ih

end
end PolygonDissection.LeafForestPropagation
