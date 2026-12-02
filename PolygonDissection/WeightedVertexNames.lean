import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators

namespace PolygonDissection.WeightedVertexNames
open scoped BigOperators

/-- Weights attached to names add over each real vertex. An extra name of
weight zero may denote an old vertex of nonzero weight. -/
def Covers {N X A : Type*} [Fintype N] [DecidableEq X] [AddCommMonoid A]
    (name : N → X) (weight : N → A) (actual : X → A) : Prop :=
  ∀ x, (∑ n ∈ Finset.univ.filter (fun n => name n = x), weight n) = actual x

/-- Counting weights over an actual component needs no injectivity of the
names and no assertion that every component has a name. -/
theorem sum_class {N X A : Type*} [Fintype N] [Fintype X] [DecidableEq X]
    [AddCommMonoid A] {name : N → X} {weight : N → A} {actual : X → A}
    (cover : Covers name weight actual) (belongs : X → Prop) [DecidablePred belongs] :
    (∑ n ∈ Finset.univ.filter (fun n => belongs (name n)), weight n) =
      ∑ x ∈ Finset.univ.filter belongs, actual x := by
  have maps : ∀ n ∈ Finset.univ.filter (fun n => belongs (name n)),
      name n ∈ Finset.univ.filter belongs := by simp
  rw [← Finset.sum_fiberwise_of_maps_to maps weight]
  apply Finset.sum_congr rfl
  intro x hx
  have hx' : belongs x := (Finset.mem_filter.mp hx).2
  have eq : (Finset.univ.filter (fun n => belongs (name n))).filter
      (fun n => name n = x) = Finset.univ.filter (fun n => name n = x) := by
    ext n
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨And.right, fun h => ⟨h.symm ▸ hx', h⟩⟩
  rw [eq, cover x]

theorem comp {N M X A : Type*} [Fintype N] [Fintype M] [DecidableEq M]
    [DecidableEq X] [AddCommMonoid A] {f : N → M} {name : M → X}
    {u : N → A} {v : M → A} {w : X → A}
    (h : Covers f u v) (k : Covers name v w) : Covers (name ∘ f) u w := by
  intro x
  exact (sum_class h (fun m => name m = x)).trans (k x)

/-- Adding neutral names leaves each vertex's total weight unchanged,
including where a new name repeats an old point. -/
theorem add_neutral {N Extra X A : Type*} [Fintype N] [Fintype Extra]
    [DecidableEq X] [AddCommMonoid A]
    {name : N → X} {weight : N → A} {actual : X → A}
    (h : Covers name weight actual) (extra : Extra → X) :
    Covers (Sum.elim name extra) (Sum.elim weight (fun _ => 0)) actual := by
  intro x
  simpa only [Finset.sum_filter, Fintype.sum_sum_type, Sum.elim_inl,
    Sum.elim_inr, ite_self, Finset.sum_const_zero, add_zero] using h x

end PolygonDissection.WeightedVertexNames
#print axioms PolygonDissection.WeightedVertexNames.comp

#print axioms PolygonDissection.WeightedVertexNames.add_neutral
