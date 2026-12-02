import PolygonDissection.ExteriorExactStarts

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
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
private def startAt (d : Ends w C) := w.data.start d.val
local notation "pt" => startAt w C

theorem third_stops (bound : Nat.card (Pass w C) ≤ 2) (c : H)
    (h₁ : stop D K (N c)=false) (h₂ : stop D K (N (N c))=false) :
    stop D K (N (N (N c)))=true := by
  by_contra bad
  let b := N c
  let f := N b
  let d := N f
  have mid : stop D K f=false := h₂
  simp only [stop,decide_eq_false_iff_not,not_or] at mid
  have distinct := actual_flat_neighbors_distinct D K hit (augmented_degree_two D C)
    (augmented_true D C) w.vertices w.size w.distinct w.boundary w.intersections w.exactParams
    w.vertex_mem f mid.1 mid.2
  have back : (N).symm f=b := (N).symm_apply_apply b
  rw [back] at distinct
  let triple : Fin 3 → Pass w C := ![⟨b,h₁⟩,⟨f,h₂⟩,⟨d,Bool.eq_false_iff.mpr bad⟩]
  have inj : Function.Injective triple := by
    intro i j h
    have eq := congrArg (fun t : Pass w C => pt t.val) h
    fin_cases i <;> fin_cases j <;> first
      | rfl
      | exact (distinct.1 eq).elim
      | exact (distinct.2.1 eq).elim
      | exact (distinct.2.2 eq).elim
      | exact (distinct.1 eq.symm).elim
      | exact (distinct.2.1 eq.symm).elim
      | exact (distinct.2.2 eq.symm).elim
  have size := Nat.card_le_card_of_injective triple inj
  rw [show Nat.card (Fin 3)=3 by simp] at size
  omega

/-- On every actual true edge, including edges spanning two consecutive
flat passes, the model's short-finish reader gives the real ordered end. -/
theorem true_finish (bound : Nat.card (Pass w C) ≤ 2)
    (e : RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))) :
    (piecesOnly w.edges).q e=shortFinish N (pt) (stop D K) (firstAtom w C e) := by
  let h := (realTrueEquiv D w.edges (fun _ => rfl)) e
  exact read_shortFinish D K hit (augmented_degree_two D C) (augmented_true D C)
    (firstAtom w C e) h.property h.val.property (third_stops w C ext bound)

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.true_finish
