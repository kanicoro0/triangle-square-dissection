import PolygonDissection.ExteriorAtomOverlap
import PolygonDissection.ExteriorFirstChord

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount
noncomputable section
open scoped Classical

variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "Edges" => RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))
local notation "H" => Ends w C
local notation "E" => piecesOnly w.edges
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "B" => realTrueEquiv D w.edges (fun _ => rfl)

def firstStops : Edges ≃ {a : H // a.val.1≠none ∧ stop D K a=true} where
  toFun e := ⟨firstAtom w C e,(B e).property,(stop_real D K _ (B e).property).mpr (B e).val.property⟩
  invFun a := (B).symm ⟨⟨a.val.val,(stop_real D K _ a.property.1).mp a.property.2⟩,a.property.1⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- Exact classification of every actual true edge by its first atom,
the exterior owner and just the three adjacent stop tests. -/
theorem free_iff_local
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (w.data.start a.val.val)=3) (e : Edges) :
    let a := firstAtom w C e
    let b := T a
    FreeEdge w e ↔ b.val.1=none ∨ stop D K (N a)=false ∨ stop D K b=false ∨ stop D K (N b)=false := by
  let a := firstAtom w C e
  let b := T a
  have twin := kernelTwin_involutive D K hit (augmented_degree_two D C)
  change FreeEdge w e ↔ b.val.1=none ∨ stop D K (N a)=false ∨ stop D K b=false ∨ stop D K (N b)=false
  constructor
  · intro free
    obtain out|⟨f,eq|eq|eq⟩ := unmatched_first w C ext e free
    · exact Or.inl out
    · right; left; change a=(N).symm f.val at eq; rw [eq,(N).apply_symm_apply]; exact f.property
    · right; right; left; change a=T f.val at eq; change stop D K (T a)=false
      rw [eq,twin]; exact f.property
    · right; right; right; change a=T ((N).symm f.val) at eq; change stop D K (N (T a))=false
      rw [eq,twin,(N).apply_symm_apply]; exact f.property
  · intro mark
    obtain ⟨cl,reg,_,apart⟩ := withExterior_data _ _ hX hp cover dis
    by_cases pass : stop D K (N a)=false
    · exact long_free w C ext e pass cl reg apart triple
    rintro ⟨o,left,right⟩
    have h := twin_stops_of_reverse w C ext hX hp cover dis e o (Bool.eq_true_of_not_eq_false pass) left right
    change b.val.1=_ ∧ stop D K b=true ∧ stop D K (N b)=true at h
    rcases mark with out|h'|h'|h'
    · simpa [h.1] using out
    · exact pass h'
    · simp [h.2.1] at h'
    · simp [h.2.2] at h'

/-- Real unmatched occurrences and marked true starts are the same
indexed objects. This equivalence is valid with any number of passes. -/
def unmatchedStarts
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (w.data.start a.val.val)=3) :
    {e : Edges // FreeEdge w e} ≃
      {a : {a : H // a.val.1≠none ∧ stop D K a=true} //
        (T a.val).val.1=none ∨ stop D K (N a.val)=false ∨
        stop D K (T a.val)=false ∨ stop D K (N (T a.val))=false} :=
  (firstStops w C).subtypeEquiv (fun e => free_iff_local w C ext hX hp cover dis triple e)

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.unmatchedStarts
