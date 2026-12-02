import PolygonDissection.ExteriorAllBoundaryNames
import PolygonDissection.ExteriorOneRun
import PolygonDissection.ExteriorNamedPass

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRealPieces LeafSingleFlatLine CellBoundaryChain LeafProjectedArea
noncomputable section
open scoped Classical
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)

/-- The split is by the owner opposite the actual first atom. It partitions
occurrences even when two distinct chains share a physical endpoint. -/
def diskLeafUnion : Outside w C ext ⊕ Internal w C ext ≃ {e // FreeEdge w e} where
  toFun := Sum.elim (fun e => ⟨e.val,e.property.1⟩) (fun e => ⟨e.val,e.property.1⟩)
  invFun e := if h : (CellKernelIntervals.kernelTwin w.data (augmented w.data C)
    (augmentedHits w C ext) (firstAtom w C e.val)).val.1=none then Sum.inl ⟨e.val,e.property,h⟩
    else Sum.inr ⟨e.val,e.property,h⟩
  left_inv := by
    rintro (⟨e,free,h⟩|⟨e,free,h⟩) <;> dsimp only [Sum.elim_inl,Sum.elim_inr]
    · rw [dif_pos h]
    · rw [dif_neg h]
  right_inv := by
    intro e
    dsimp only
    split <;> rfl

end
end PolygonDissection.ExteriorZeroLeaves

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualCongruence LeafActualPairing LeafGeometricPairing LeafPairTransport LeafTrueEdges
open LeafRealPieces ExteriorZeroLeaves
noncomputable section
open scoped Classical
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "L" => Leaf (I T S)

private theorem no_opposite (a : L) : ¬ ∃ b, opposite (p T S) (q T S) placement a.val b := by
  rintro h
  have ne : ∀ z, p T S z≠q T S z := by
    rintro (e|e)
    · exact ((T).edge e).1
    · exact ((S).edge e).1
  have fixed := a.property
  change overlap (p T S) (q T S) placement a.val = a.val at fixed
  unfold overlap at fixed
  rw [dif_pos h] at fixed
  exact opposite_ne _ _ _ ne (Classical.choose_spec h) fixed.symm

/-- The disk-specific occurrence enumerations compose onto exactly the
geometric leaf type consumed by the real matching, path and phase lemmas. -/
def actualLeafUnion : {e // FreeEdge t e} ⊕ {e // FreeEdge s e} ≃ L :=
  Equiv.ofBijective (Sum.elim (leftLeaf f t s) (rightLeaf f t s)) (by
    constructor
    · rintro (a|a) (b|b) eq
      · exact congrArg Sum.inl (Subtype.ext (Sum.inl.inj (congrArg Subtype.val eq)))
      · exact Sum.noConfusion (congrArg Subtype.val eq)
      · exact Sum.noConfusion (congrArg Subtype.val eq)
      · exact congrArg Sum.inr (Subtype.ext (Sum.inr.inj (congrArg Subtype.val eq)))
    · rintro ⟨a,ha⟩
      cases a with
      | inl e =>
        refine ⟨Sum.inl ⟨e,?_⟩,rfl⟩
        rintro ⟨b,pq,qp⟩
        exact no_opposite f t s ⟨_,ha⟩ ⟨Sum.inl b,rfl,qp.symm,pq.symm⟩
      | inr e =>
        refine ⟨Sum.inr ⟨e,?_⟩,rfl⟩
        rintro ⟨b,pq,qp⟩
        exact no_opposite f t s ⟨_,ha⟩ ⟨Sum.inr b,rfl,qp.symm,pq.symm⟩)

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.actualLeafUnion
