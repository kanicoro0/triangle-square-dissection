import PolygonDissection.ExteriorWordDirections
import PolygonDissection.ExteriorSquareRead

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafLengthAdditivity
open CellKernelIntervals CellKernelFaces CellKernelCount CellKernelOrders CellKernelMarking CellKernelWord
open ExteriorChordWinding
open scoped BigOperators Classical
noncomputable section
set_option maxRecDepth 12000
set_option maxHeartbeats 900000
variable {P : Fin 3 → Set Plane}

def rowNumber (w : Word) (i : Fin (letters w).length) := (sideNumbers w)[i.val]!
def wordTip (w : Word) (i : Fin (letters w).length) := ((letters w).get i).1

structure OuterRows (side : Bool) (w : Word) (point : Fin (letters w).length → Plane) : Prop where
  bounds : ∀ i, rowNumber w i < (if side then 4 else 3)
  totals : ∀ r : Fin (if side then 4 else 3),
    (∑ i, if rowNumber w i=r.val then length (point i) (point (cyclicNext i)) else 0)=
      (if side then 1 else unitAreaSide)
  angles : ∀ i, ∃ r : ℚ, chordArg (point i) (point (cyclicNext i))=phase r
  same : side=false → ∀ i j, rowNumber w i=rowNumber w j →
    chordArg (point i) (point (cyclicNext i))=chordArg (point j) (point (cyclicNext j))

private theorem target_mem {X : Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
    (hX : SimplePolygon X) (a : OuterDart w.data C) : w.data.start a.val.val∈X := by
  have own := (mem_faceSet ..).mp a.property
  have fr := w.start_frontier a.val.val
  rw [own] at fr
  change w.data.start a.val.val∈frontier (interior X)ᶜ at fr
  rw [(exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)).2.2] at fr
  exact hX.1.isClosed.frontier_subset fr

theorem triangle_outside_rows (t : Raw (withExterior (triangle unitAreaSide) P))
    (w : Word) (syntaxOK : rowSyntax 3 w) (lin : linearTips w)
    (e : Fin (letters w).length ≃ OuterDart t.data triangleCorners)
    (labels : ∀ i, (decide (t.data.start (e i).val.val∈triangleCorners),ports t.data (t.data.start (e i).val.val))=
      (letters w).get i)
    (step : ∀ i, next t.data (keep t.data triangleCorners) (triangle_keep_hits t)
      (e (cyclicNext i)).val=(e i).val) :
    OuterRows false w (fun i => t.data.start (e i).val.val) := by
  let pt (i) := t.data.start (e i).val.val
  have mem (i) := target_mem t triangleCorners (TargetSimpleTriangle.simple_triangle _ unit_side_pos) (e i)
  have tip (i) : wordTip w i=decide (pt i∈triangleCorners) := (congrArg Prod.fst (labels i)).symm
  choose side runs using TriangleSide.named_steps t e step
  have stay (i) (h : wordTip w (cyclicNext i)=false) : side (cyclicNext i)=side i :=
    (TriangleSide.adjacent (runs i) (runs _) (by rw [tip] at h; exact of_decide_eq_false h)).symm
  refine ⟨syntaxOK.1,?_,fun i => ⟨_,TriangleSide.phase_of_run (runs i)⟩,?_⟩
  · intro r
    apply chart_rows (rowNumber w) (wordTip w) pt side (TriangleSide.coord unitAreaSide) unitAreaSide
    · intro i
      exact ⟨(TriangleSide.coord_bounds (mem i) (runs i).1).1,(TriangleSide.coord_bounds (mem _) (runs i).2.1).2⟩
    · exact fun i => TriangleSide.distance (runs i)
    · exact fun i => (runs i).2.2
    · intro i h; rw [tip] at h; exact TriangleSide.coord_corner (of_decide_eq_true h) (runs i).1
    · intro i h; rw [tip] at h; exact TriangleSide.coord_corner (of_decide_eq_true h) (runs i).2.1
    · exact stay
    · exact syntaxOK.2.1
    · exact syntaxOK.2.2
  · intro _ i j eq
    have same := constant_on_row (rowNumber w) (wordTip w) side lin stay i j eq
    rw [TriangleSide.phase_of_run (runs i),TriangleSide.phase_of_run (runs j),same]

theorem square_outside_rows (s : Raw (withExterior (square 1) P)) (w : Word) (syntaxOK : rowSyntax 4 w)
    (e : Fin (letters w).length ≃ OuterDart s.data squareCorners)
    (labels : ∀ i, (decide (s.data.start (e i).val.val∈squareCorners),ports s.data (s.data.start (e i).val.val))=
      (letters w).get i)
    (step : ∀ i, next s.data (keep s.data squareCorners) (square_keep_hits s)
      (e (cyclicNext i)).val=(e i).val) :
    OuterRows true w (fun i => s.data.start (e i).val.val) := by
  let pt (i) := s.data.start (e i).val.val
  let hX := TargetSimpleSquare.simple_unit_square
  have mem (i) := target_mem s squareCorners hX (e i)
  have tip (i) : wordTip w i=decide (pt i∈squareCorners) := (congrArg Prod.fst (labels i)).symm
  have ext := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hd : Disjoint (square 1) (interior (withExterior (square 1) P none)) := by
    change Disjoint (square 1) (interior ((interior (square 1))ᶜ)); rw [ext.1]; exact disjoint_compl_right
  have cv : Convex ℝ (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod]; exact (convex_Icc (𝕜:=ℝ) (0:ℝ) 1).prod (convex_Icc 0 1)
  have cw (i) : TargetSideSupport.CWStep (pt (cyclicNext i)) (pt i) := by
    let d := (e (cyclicNext i)).val
    have outside := (mem_faceSet ..).mp (e (cyclicNext i)).property
    have dir := TargetSideSupport.square_run_clockwise s.data (keep s.data squareCorners)
      (fun p hp => Or.inl ((mem_squareCorners p).mpr hp))
      (TargetSideSupport.raw_square_clockwise s.data s.vertices s.boundary s.exactParams ext.2.2 hd hX.1.isClosed cv)
      (interval_spec s.data _ (square_keep_hits s) d.val).1 outside
    have loc := congrArg (fun z : Retained s.data (keep s.data squareCorners) => s.data.start z.val) (step i)
    change s.data.start (kernelRho s.data _ (kernelTwin s.data _ (square_keep_hits s) d)).val=pt i at loc
    rw [kernel_successor,s.data.phi_endpoint] at loc
    rw [←loc]; exact dir
  choose side runs using fun i => SquareSide.of_reverse (cw i)
  have positive (i) : SquareSide.coord (side i) (pt i)<SquareSide.coord (side i) (pt (cyclicNext i)) := by
    have h := runs i
    generalize side i = j at h ⊢
    fin_cases j <;> simp [SquareSide.runs,SquareSide.coord] at h ⊢ <;> linarith [h.2.2]
  refine ⟨syntaxOK.1,?_,fun i => SquareSide.rational_phase (runs i),by intro absurd; contradiction⟩
  intro r
  apply chart_rows (rowNumber w) (wordTip w) pt side SquareSide.coord 1
  · exact fun i => ⟨(SquareSide.coord_bounds (mem i) _).1,(SquareSide.coord_bounds (mem _) _).2⟩
  · exact fun i => SquareSide.distance (runs i)
  · exact positive
  · intro i h; rw [tip] at h; exact SquareSide.coord_corner (of_decide_eq_true h) _
  · intro i h; rw [tip] at h; exact SquareSide.coord_corner (of_decide_eq_true h) _
  · intro i h
    rw [tip] at h
    have eq := SquareSide.local_order (runs i) (runs (cyclicNext i)) (mem _) (mem _)
    simpa only [if_neg (fun hc => of_decide_eq_false h ((mem_squareCorners _).mpr hc))] using eq
  · exact syntaxOK.2.1
  · exact syntaxOK.2.2
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.triangle_outside_rows
#print axioms PolygonDissection.ExteriorPortWords.square_outside_rows
