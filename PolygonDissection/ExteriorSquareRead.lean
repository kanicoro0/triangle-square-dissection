import PolygonDissection.ExteriorOwnerPalette
import PolygonDissection.ExteriorSquareSide
import PolygonDissection.ExteriorFrameLeaf

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelMarking CellKernelIntervals CellKernelOrders CellKernelWord CellKernelFaces
open CellKernelCount CellOwnerWitness TargetSideSupport
open scoped Classical
noncomputable section
variable {P : Fin 3 → Set Plane} (s : Raw (withExterior (square 1) P))
variable (hp : ∀ i, SimplePolygon (P i)) (cover : (⋃ i,P i)=square 1)

include hp cover

/-- Table sites, edge owners and oriented physical side numbers all read
the same cyclic boundary of the actual square. The row changes at exactly
the four target corners, including a corner occupied by three owners. -/
theorem square_side_read (a : Retained s.data (keep s.data squareCorners)) (ha : a.val.1=none)
    (layout : Word) (rot : List.IsRotated (word s.data squareCorners s.vertices (square_keep_hits s)
      a ha s.start_mem_vertices) (letters layout)) :
    ∃ (site : Fin (letters layout).length ≃ OuterDart s.data squareCorners)
      (owner : Fin (letters layout).length → Fin 3) (row : Fin (letters layout).length → Fin 4),
    ∀ j : Fin (letters layout).length,
      let p := s.data.start (site j).val.val
      let k := cyclicNext j
      let q := s.data.start (site k).val.val
      (decide (p∈squareCorners),ports s.data p)=(letters layout).get j ∧
      p∈P (owner j) ∧ p∈P (owner k) ∧ (owner j=owner k ↔ ports s.data p=0) ∧
      (ports s.data p=2 → ∀ i,p∈P i) ∧ SquareSide.runs (row j) p q ∧
      (p∈squareCorners → p=TargetSimpleSquare.corners (row j)) ∧
      row k=(if q∈squareCorners then row j+1 else row j) := by
  classical
  obtain ⟨site,owner,read⟩ := owner_palette s squareCorners (square_keep_hits s) a ha layout rot
    (fun i => (hp i).1.isClosed)
  let pt (j) := s.data.start (site j).val.val
  have inTarget (j) : pt j∈square 1 := cover ▸ mem_iUnion.mpr ⟨_,(read j).2.1⟩
  let hX := TargetSimpleSquare.simple_unit_square
  have ext := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hd : Disjoint (square 1) (interior (withExterior (square 1) P none)) := by
    change Disjoint _ (interior ((interior (square 1))ᶜ)); rw [ext.1]; exact disjoint_compl_right
  have cv : Convex ℝ (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod]; exact (convex_Icc (𝕜:=ℝ) (0:ℝ) 1).prod (convex_Icc 0 1)
  have step (j) : CWStep (pt (cyclicNext j)) (pt j) := by
    let d := (site (cyclicNext j)).val
    have outside := (mem_faceSet s.data (keep s.data squareCorners) none d).mp (site (cyclicNext j)).property
    have h := square_run_clockwise s.data (keep s.data squareCorners) (fun p hp => Or.inl ((mem_squareCorners p).mpr hp))
      (raw_square_clockwise s.data s.vertices s.boundary s.exactParams ext.2.2 hd hX.1.isClosed cv)
      (interval_spec s.data (keep s.data squareCorners) (square_keep_hits s) d.val).1 outside
    have loc := congrArg (fun z : Retained s.data (keep s.data squareCorners) => s.data.start z.val) (read j).2.2.2.2.2
    change s.data.start (kernelRho s.data _ (kernelTwin s.data _ (square_keep_hits s) d)).val=pt j at loc
    rw [kernel_successor,s.data.phi_endpoint] at loc
    exact loc ▸ h
  choose row runs using fun j => SquareSide.of_reverse (step j)
  refine ⟨site,owner,row,fun j => ?_⟩
  have z := read j
  refine ⟨z.1,z.2.1,z.2.2.1,z.2.2.2.1,z.2.2.2.2.1,runs j,
    fun hc => SquareSide.start_corner (runs j) (inTarget _) ((mem_squareCorners _).mp hc),?_⟩
  simpa only [mem_squareCorners] using SquareSide.local_order (runs j) (runs (cyclicNext j)) (inTarget _) (inTarget _)

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.square_side_read
