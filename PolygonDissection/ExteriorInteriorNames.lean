import PolygonDissection.ExteriorOldSites
import Mathlib.Data.Fintype.EquivFin

namespace PolygonDissection.ExteriorPortWords
open ProblemStatement LeafRawPlacement LeafSharedRawSurplus SharedFrameLayout CellKernelCount
open scoped Classical
noncomputable section

private theorem flat_is_inner {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
    (p : ↥w.vertices) (h : role w C p=.flat) : p∈w.interiorBranches := by
  by_cases ext : onExterior w.data p.val
  · simp only [role,if_pos ext] at h
    have never (b : Bool) (k : Nat) : outerRole b k≠.flat := by
      cases b <;> rcases k with _|_|k <;> simp [outerRole]
    exact (never _ _ h).elim
  · simp only [role,if_neg ext] at h
    split at h
    · exact (w.mem_interiorBranches _).mpr ⟨ext,by assumption⟩
    · contradiction

/-- Number actual interior triples in the order required by diskData:
all flat triples first. The two injections have disjoint images and
their union contains every interior triple. -/
theorem interior_names {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane) {f q : Nat}
    (flats : f=count (role w C) .flat) (total : q=CellKernelCount.qCount w.data w.vertices) :
    ∃ e : Fin f ⊕ Fin (q-f) ≃ ↥w.interiorBranches,
      (∀ j, role w C (e (.inl j)).val=.flat) ∧ ∀ j, role w C (e (.inr j)).val≠.flat := by
  classical
  let flat (p : ↥w.interiorBranches) := role w C p.val=.flat
  let forget : {p // flat p} ≃ {p // role w C p=.flat} := {
    toFun := fun p => ⟨p.val.val,p.property⟩
    invFun := fun p => ⟨⟨p.val,flat_is_inner w C p.val p.property⟩,p.property⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }
  have nf : Fintype.card {p // flat p}=f := by
    rw [← Nat.card_eq_fintype_card,Nat.card_congr forget,flats]; rfl
  have nq : Fintype.card ↥w.interiorBranches=q := (Fintype.card_coe _).trans (w.interiorBranches_card.trans total.symm)
  have nr : Fintype.card {p // ¬flat p}=q-f := by rw [Fintype.card_subtype_compl,nq,nf]
  let first := (Fintype.equivFinOfCardEq nf).symm
  let last := (Fintype.equivFinOfCardEq nr).symm
  exact ⟨(Equiv.sumCongr first last).trans (Equiv.sumCompl flat),
    fun j => (first j).property,fun j => (last j).property⟩

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.interior_names
