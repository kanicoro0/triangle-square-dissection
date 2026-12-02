import PolygonDissection.ExteriorBoundaryLeaf

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces

noncomputable section
open scoped Classical
variable {A : Type*} [Fintype A] {X : Set Plane} {P : A → Set Plane}
variable (w : Raw (withExterior X P)) (C : Finset Plane) (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "Edges" => RealEdges w.edges (Option.some : A → Option A)
local notation "E" => piecesOnly w.edges
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "B" => realTrueEquiv D w.edges (fun _ => rfl)

def firstAtom (e : Edges) : H := ⟨(B e).val.val,augmented_true D C _ (B e).property (B e).val.property⟩

theorem firstAtom_injective : Function.Injective (firstAtom w C) := by
  intro e f eq
  apply (B).injective
  exact Subtype.ext (Subtype.ext (congrArg (fun z : H => z.val) eq))

theorem atom_finish (e : Edges) (atEnd : stop D K (N (firstAtom w C e))=true) :
    (E).q e = (D).finish (intervalLast D K hit (firstAtom w C e).val) := by
  let a := firstAtom w C e
  have owner : a.val.1≠none := (B e).property
  have ownerNext : (N a).val.1=a.val.1 := next_owner D K hit a
  have corner := (stop_real D K (N a) (fun eq => owner (ownerNext.symm.trans eq))).mp atEnd
  rw [ownerNext] at corner
  change trueCorner _ ((D).start (CellKernelFaces.next D K hit a).val) at corner
  rw [next_point] at corner
  have last := retained_is_true D K hit a (fun d ho hc => augmented_true D C d (ho ▸ owner) hc)
    (B e).val.property corner
  change (D).start (nextTrue D (B e).val).val=_
  rw [nextTrue_point]
  exact congrArg w.data.finish last

/-- An unmatched actual edge whose first atom faces the interior touches
a true flat pass at one of just three specified positions. This does
not require the full list of raw vertices or a bound on their number. -/
theorem unmatched_first (e : Edges) (free : FreeEdge w e) :
    let a := firstAtom w C e
    (T a).val.1=none ∨ ∃ f : Pass w C,
      a=(N).symm f.val ∨ a=T f.val ∨ a=T ((N).symm f.val) := by
  let a := firstAtom w C e
  let b := T a
  by_cases out : b.val.1=none
  · exact Or.inl out
  right
  have twin := kernelTwin_involutive D K hit (augmented_degree_two D C) a
  by_cases h : stop D K (N a)=false
  · exact ⟨⟨N a,h⟩,Or.inl ((N).symm_apply_apply a).symm⟩
  by_cases k : stop D K b=false
  · exact ⟨⟨b,k⟩,Or.inr (Or.inl twin.symm)⟩
  by_cases l : stop D K (N b)=false
  · exact ⟨⟨N b,l⟩,Or.inr (Or.inr (by rw [(N).symm_apply_apply]; exact twin.symm))⟩
  have corner := (stop_real D K b out).mp (Bool.eq_true_of_not_eq_false k)
  let other : Edges := (B).symm ⟨⟨b.val,corner⟩,out⟩
  have bo : firstAtom w C other=b := rfl
  have ends := reverse_endpoints D K hit (augmented_degree_two D C) a
  exfalso
  apply free
  refine ⟨other,ends.1.trans (atom_finish w C ext e (Bool.eq_true_of_not_eq_false h)).symm,?_⟩
  rw [atom_finish w C ext other (bo ▸ Bool.eq_true_of_not_eq_false l),bo]
  exact ends.2

set_option maxHeartbeats 900000 in
/-- At most three internal free starts per pass, independently of side
counts or numbers of raw subdivisions. Classification uses the same disk
and is meaningful before any combinatorial layout is selected. -/
theorem internal_leaf_bound :
    Nat.card {e : Edges // FreeEdge w e ∧ (T (firstAtom w C e)).val.1≠none} ≤
      3 * Nat.card (Pass w C) := by
  let X := {e : Edges // FreeEdge w e ∧ (T (firstAtom w C e)).val.1≠none}
  let arm (k : Fin 3) (f : Pass w C) : H :=
    ![(N).symm f.val,T f.val,T ((N).symm f.val)] k
  have coversArm (e : X) : ∃ u : Fin 3 × Pass w C, firstAtom w C e.val=arm u.1 u.2 := by
    obtain ⟨f,h|h|h⟩ := (unmatched_first w C ext e.val e.property.1).resolve_left e.property.2
    · exact ⟨(0,f),h⟩
    · exact ⟨(1,f),h⟩
    · exact ⟨(2,f),h⟩
  have inj : Function.Injective (fun e : X => (coversArm e).choose) := by
    intro e e' h
    apply Subtype.ext
    apply firstAtom_injective w C
    exact (coversArm e).choose_spec.trans ((congrArg (fun u : Fin 3 × Pass w C => arm u.1 u.2) h).trans
      (coversArm e').choose_spec.symm)
  simpa only [Nat.card_prod,show Nat.card (Fin 3)=3 by rw [Nat.card_eq_fintype_card,Fintype.card_fin]] using (Nat.card_le_card_of_injective (fun e : X => (coversArm e).choose) inj)

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.unmatched_first
#print axioms PolygonDissection.ExteriorZeroLeaves.internal_leaf_bound
