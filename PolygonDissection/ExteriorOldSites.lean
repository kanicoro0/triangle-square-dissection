import PolygonDissection.ExteriorWordNaming
import PolygonDissection.ExteriorProfileCharge
import PolygonDissection.LeafRawVDProfile

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement LeafRawPlacement CellKernelCount CellKernelMarking
open CellKernelIntervals CellKernelWord CellKernelOrders LeafRawVDProfile
open scoped Classical
noncomputable section
variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)

/-- The exterior word already includes split target corners. Only interior
triples have to be adjoined, regardless of the degrees at original corners. -/
def oldSites (corners : ∀ p∈C,onExterior w.data p) :
    OuterPoint w.data C w.vertices ⊕ ↥w.interiorBranches ≃ Old w C where
  toFun
    | .inl p => ⟨p.val,p.property.2⟩
    | .inr p => ⟨p.val,Or.inr (by rw [((w.mem_interiorBranches _).mp p.property).2])⟩
  invFun p := if h : onExterior w.data p.val.val then .inl ⟨p.val,h,p.property⟩
    else .inr ⟨p.val,(w.mem_interiorBranches _).mpr ⟨h,by
      have lower := p.property.resolve_left (fun hc => h (corners _ hc))
      have upper := degree_interior_le w.data p.val.val h
      simpa only [Fintype.card_fin] using le_antisymm upper lower⟩⟩
  left_inv := by
    rintro (p|p)
    · simp only [dif_pos p.property.1]
    · simp only [dif_neg ((w.mem_interiorBranches _).mp p.property).1]
  right_inv := by
    intro p
    by_cases h : onExterior w.data p.val.val <;> simp only [h,dif_pos,dif_neg,not_false_eq_true]

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.oldSites
