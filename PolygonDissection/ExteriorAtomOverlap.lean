import PolygonDissection.ExteriorMismatchStarts

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces LeafActualPairing

noncomputable section
open scoped Classical
variable {A : Type*} [Fintype A] {X : Set Plane} {P : A → Set Plane}
variable (w : Raw (withExterior X P)) (C : Finset Plane) (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "Edges" => RealEdges w.edges (Option.some : A → Option A)
local notation "E" => piecesOnly w.edges
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit

/-- A reversed complete edge on one retained atom belongs to the actual
twin's owner. An interior sample of the chord off the finite input vertex
set fixes that owner even at multiply incident endpoints. -/
theorem twin_stops_of_reverse
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (e o : Edges) (single : stop D K (N (firstAtom w C e))=true)
    (left : (E).p o=(E).q e) (right : (E).q o=(E).p e) :
    let b := T (firstAtom w C e)
    b.val.1=some ((E).owner o) ∧ stop D K b=true ∧ stop D K (N b)=true := by
  let a := firstAtom w C e
  let b := T a
  have first : (E).p e=w.data.start a.val := rfl
  have last := atom_finish w C ext e single
  have reverse := reverse_endpoints D K hit (augmented_degree_two D C) a
  have eqp : w.data.start b.val=(E).p o := reverse.1.trans (last.symm.trans left.symm)
  have eqq : w.data.finish (intervalLast D K hit b.val)=(E).q o := reverse.2.trans (first.symm.trans right.symm)
  let pts := Finset.univ.biUnion (fun i => Finset.univ.image (w.v i))
  obtain ⟨z,hz,hv⟩ := LeafOverlapGeometry.segment_avoids_finite pts _ _ ((E).edge o).1
  have closed := (withExterior_data _ _ hX hp cover dis).1
  have hb := retained_frontier w C ext b
  rw [eqp,eqq] at hb
  have he : z∈segment ℝ ((E).p e) ((E).q e) := by rwa [←left,←right,segment_symm]
  have distinct := opposite_other_owner E ⟨right.symm,left.symm⟩
  have choices := CellIncidence.original_at_most_two _ _ hX hp cover dis w.n w.v w.size
    w.distinct w.boundary w.intersections z hv (some ((E).owner e)) (some ((E).owner o)) b.val.1
    (fun eq => distinct (Option.some.inj eq)) ((hp _).1.isClosed.frontier_subset (((E).edge e).2.2.2.1 he))
    ((hp _).1.isClosed.frontier_subset (((E).edge o).2.2.2.1 hz)) ((closed _).frontier_subset (hb hz))
  have own₁ : a.val.1=some ((E).owner e) := realOwner_spec w.edges Option.some e
  have own := choices.resolve_left (fun eq => kernelTwin_other D K hit a (eq.trans own₁.symm))
  have startNext : w.data.start (N b).val=(E).q o := (next_point D K hit b).trans eqq
  have endOwner : (N b).val.1=some ((E).owner o) := (next_owner D K hit b).trans own
  change b.val.1=_ ∧ _ ∧ _
  refine ⟨own,?_,?_⟩ <;> apply decide_eq_true <;> right
  · rw [own,eqp]; exact ((E).edge o).2.1
  · rw [endOwner,startNext]; exact ((E).edge o).2.2.1

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.twin_stops_of_reverse
