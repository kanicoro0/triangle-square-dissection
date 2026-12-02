import PolygonDissection.ExteriorLeafUnion

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRealPieces LeafSingleFlatLine
noncomputable section
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)

theorem no_internal (zero : IsEmpty (Pass w C)) : IsEmpty (Internal w C ext) := by
  refine ⟨fun y => ?_⟩
  obtain ⟨g,_⟩ := (unmatched_first w C ext y.val y.property.1).resolve_left y.property.2
  exact zero.false g
end
end PolygonDissection.ExteriorZeroLeaves

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRealPieces LeafSingleFlatLine LeafGeometricPairing LeafActualPairing LeafPairTransport ExteriorZeroLeaves
noncomputable section
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "L" => LeafPairTransport.Leaf (I T S)
variable (te : Covers t triangleCorners) (se : Covers s squareCorners)

/-- This shuffle retains each occurrence and its actual orientation. -/
def splitInventory :
    (Outside t triangleCorners te ⊕ Outside s squareCorners se) ⊕
    (Internal t triangleCorners te ⊕ Internal s squareCorners se) ≃ L :=
  (Equiv.sumSumSumComm _ _ _ _).trans
    ((Equiv.sumCongr (diskLeafUnion t _ te) (diskLeafUnion s _ se)).trans (actualLeafUnion f t s))

theorem splitInventory_boundary (x : Outside t triangleCorners te ⊕ Outside s squareCorners se) :
    splitInventory f t s te se (.inl x)=Sum.elim
      (fun e : Outside t triangleCorners te => leftLeaf f t s ⟨e.val,e.property.1⟩)
      (fun e : Outside s squareCorners se => rightLeaf f t s ⟨e.val,e.property.1⟩) x := by
  cases x <;> rfl

theorem splitInventory_inner (x : Internal t triangleCorners te ⊕ Internal s squareCorners se) :
    splitInventory f t s te se (.inr x)=Sum.elim
      (fun e : Internal t triangleCorners te => leftLeaf f t s ⟨e.val,e.property.1⟩)
      (fun e : Internal s squareCorners se => rightLeaf f t s ⟨e.val,e.property.1⟩) x := by
  cases x <;> rfl

/-- It is enough to enumerate just the internal occurrences after the
two exterior cycles have been named. No comparison of cardinalities
or assumption of distinct physical positions is used in this gluing. -/
theorem full_inventory {U : Type}
    (names : U ≃ Internal t triangleCorners te ⊕ Internal s squareCorners se)
    {outside : Outside t triangleCorners te ⊕ Outside s squareCorners se → L} {inside : U → L}
    (ho : ∀ x, outside x=splitInventory f t s te se (.inl x))
    (hi : ∀ x, inside x=splitInventory f t s te se (.inr (names x))) :
    Function.Bijective (Sum.elim outside inside) := by
  let e := (Equiv.sumCongr (Equiv.refl _) names).trans (splitInventory f t s te se)
  have h : Sum.elim outside inside=e := by funext x; cases x with
    | inl a => exact ho a
    | inr b => exact hi b
  exact h ▸ e.bijective
end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.full_inventory
