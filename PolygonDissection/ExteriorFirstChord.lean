import PolygonDissection.ExteriorMismatchStarts
import PolygonDissection.ExteriorPassLeaf

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafTrueRunSegments LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces
open CellKernelCount CellAngularFiber GeometricSubdivision

noncomputable section
open scoped Classical

private theorem on_shorter_ray {a b c v : Plane} {r s : ℝ}
    (hr : 0<r) (hs : 0<s) (le : r≤s)
    (bx : b.1-a.1=r*v.1) (by' : b.2-a.2=r*v.2)
    (cx : c.1-a.1=s*v.1) (cy : c.2-a.2=s*v.2) : b∈segment ℝ a c := by
  rw [← SimplePolygonLocal.edgeSet_eq_segment]
  refine ⟨r/s,⟨(div_pos hr hs).le,(div_le_one hs).mpr le⟩,?_⟩
  apply Prod.ext
  · change a.1+r/s*(c.1-a.1)=b.1
    rw [cx]; field_simp; nlinarith [congrArg (·*s) bx]
  · change a.2+r/s*(c.2-a.2)=b.2
    rw [cy]; field_simp; nlinarith [congrArg (·*s) by']

variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "Edges" => RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))
local notation "E" => piecesOnly w.edges
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "B" => realTrueEquiv D w.edges (fun _ => rfl)

/-- The first augmented interval ends on the actual true edge. Its
positive raw-ray multiplier cannot extend beyond the next true corner,
even for a nonconvex owner with unboundedly many original sides. -/
theorem first_on_chord (e : Edges) :
    w.data.start (N (firstAtom w C e)).val ∈ segment ℝ ((E).p e) ((E).q e) := by
  let a := firstAtom w C e
  let c := B e
  let p := w.data.start a.val
  let q := w.data.finish (intervalLast D K hit a.val)
  let b := w.data.finish (trueLast D c.val)
  let v := w.data.finish a.val-p
  have h := first_run D K hit (augmented_true D C) a c.property
  obtain ⟨r,hr,x,y,_,ends⟩ := trueRun_chord D w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ h rfl
  obtain ⟨s,hs,z,t,_,_⟩ := trueRun_chord D w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ (trueRun_spec D c.val).1 rfl
  change q.1-p.1=r*v.1 at x
  change q.2-p.2=r*v.2 at y
  change b.1-p.1=s*v.1 at z
  change b.2-p.2=s*v.2 at t
  have bp : (E).q e=b := nextTrue_point D c.val
  change w.data.start (CellKernelFaces.next D K hit a).val ∈ segment ℝ p ((E).q e)
  rw [next_point,bp]
  by_cases le : r≤s
  · exact on_shorter_ray hr hs le x y z t
  · have inAtom := on_shorter_ray hs hr (le_of_not_ge le) z t x y
    rw [← SimplePolygonLocal.edgeSet_eq_segment] at inAtom
    obtain h₁|h₂ := ends b inAtom (trueRun_spec D c.val).2
    · exact (((E).edge e).1 (h₁.symm.trans bp.symm)).elim
    · exact h₂ ▸ (right_mem_segment ℝ p b)

theorem long_free (e : Edges) (pass : stop D K (N (firstAtom w C e))=false)
    (closed : ∀ i, IsClosed (withExterior X P i))
    (reg : ∀ i, closure (interior (withExterior X P i))=withExterior X P i)
    (dis : Pairwise (fun i j => Disjoint (interior (withExterior X P i)) (interior (withExterior X P j))))
    (triple : ∀ a : Pass w C, degree D (w.data.start a.val.val)=3) : FreeEdge w e := by
  let f : Pass w C := ⟨N (firstAtom w C e),pass⟩
  apply ExteriorContainingEdge.pass_on_edge_free w C closed reg dis f (triple f) e
    _ (first_on_chord w C ext e)
  exact (realOwner_spec w.edges Option.some e).symm.trans (next_owner D K hit (firstAtom w C e)).symm

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.first_on_chord
#print axioms PolygonDissection.ExteriorZeroLeaves.long_free
