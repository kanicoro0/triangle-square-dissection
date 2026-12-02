import PolygonDissection.LeafRawTargetProfile
import PolygonDissection.TargetBoundaryIncidence

namespace PolygonDissection.LeafRawTargetProfile

open Set ProblemStatement CommonEdgeOwners TargetCornerOwnership LeafRawPlacement
open CellOwnerWitness CellFaceOrder DirectedCells GeometricSubdivision CellIncidence
open CellKernelCount CellKernelMarking CellKernelIntervals TargetBoundaryIncidence
noncomputable section

variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (f : Fin 3 → RigidMotion)
variable (hp : ∀ i, SimplePolygon (P i))
variable (ht : (⋃ i, P i) = triangle unitAreaSide)
variable (hs : (⋃ i, (f i).toEquiv '' P i) = square 1)
variable (hd : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))

local notation "D" => t.data
local notation "R" => keep D triangleCorners
local notation "K" => Retained D R

theorem triangle_keep_hits : ∀ i, ∃ d : FaceCell (t.s i), R (t.data.start ⟨i,d⟩) := by
  refine t.keep_hits triangleCorners ⟨corner unitAreaSide 0, ?_, ?_⟩
  · exact (mem_triangleCorners _).mpr ⟨0,rfl⟩
  · exact (triangle_corner_raw t _ ((mem_triangleCorners _).mpr ⟨0,rfl⟩)).1

def triangleDart (i : Fin 3) : K :=
  let hm := (mem_triangleCorners (corner unitAreaSide i)).mpr ⟨i,rfl⟩
  let d := ((triangle_corner_raw t _ hm).2).choose
  ⟨d, Or.inl (by
    rw [((triangle_corner_raw t _ hm).2).choose_spec.1]
    exact hm)⟩

theorem triangleDart_start (i : Fin 3) : t.data.start (triangleDart t i).val = corner unitAreaSide i :=
  ((triangle_corner_raw t _ ((mem_triangleCorners _).mpr ⟨i,rfl⟩)).2).choose_spec.1

theorem triangleDart_owner (i : Fin 3) : (triangleDart t i).val.1 = none :=
  ((triangle_corner_raw t _ ((mem_triangleCorners _).mpr ⟨i,rfl⟩)).2).choose_spec.2

theorem triangleDart_injective : Function.Injective (triangleDart t) := by
  intro i j he
  apply triangle_corner_injective
  rw [← triangleDart_start t i, he, triangleDart_start]

include hp ht hs hd in
/-- An actual exterior corner cannot be followed by another
triangle corner. The successor has a real internal port. -/
theorem triangle_successor_noncorner (a : K) (ha : a.val.1 = none)
    (hc : t.data.start a.val ∈ triangleCorners) :
    t.data.start (CellKernelFaces.next D R (triangle_keep_hits t) a).val ∉ triangleCorners := by
  intro hnext
  let N := CellKernelFaces.next D R (triangle_keep_hits t)
  let ds := keep_degree_two D triangleCorners
  have hfinish : t.data.start (N a).val = t.data.finish (intervalLast D R (triangle_keep_hits t) a.val) := by
    dsimp only [N]
    rw [CellKernelFaces.next, kernel_successor D R (triangle_keep_hits t) a, t.data.phi_endpoint]
  obtain ⟨i,hi⟩ := (mem_triangleCorners _).mp hc
  obtain ⟨j,hj⟩ := (mem_triangleCorners _).mp hnext
  have hne : i ≠ j := by
    intro h
    have he : t.data.start (N a).val = t.data.start a.val := hj.trans (h ▸ hi).symm
    have hfix := CellKernelFaces.face_vertex_injective D R (N a) a
      (CellKernelFaces.next_owner D R (triangle_keep_hits t) a) he
    have hnew (k : Fin 3) (hk : k ≠ i) : a ≠ triangleDart t k := by
      intro e
      exact hk (triangle_corner_injective ((triangleDart_start t k).symm.trans
        ((congrArg (fun d : K => t.data.start d.val) e).symm.trans hi)))
    let k := if i = 0 then (1 : Fin 3) else 0
    have hk : k ≠ i := by
      unfold k
      split
      · next h => rw [h]; decide
      · next h => exact Ne.symm h
    exact next_ne_of_same_owner D R (triangle_keep_hits t) ds a (triangleDart t k)
      (ha.trans (triangleDart_owner t k).symm) (hnew k hk) hfix
  obtain ⟨hclosed,_,_,_⟩ := withExterior_data (triangle unitAreaSide) P
    (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ht hd
  have hstart (d : Occurrence t.n t.s) : t.data.start d ∈ withExterior (triangle unitAreaSide) P d.1 :=
    (hclosed d.1).frontier_subset (t.start_frontier d)
  have hend (d : Occurrence t.n t.s) : t.data.finish d ∈ withExterior (triangle unitAreaSide) P d.1 := by
    simpa only [t.data.phi_endpoint] using hstart (t.data.phi d)
  have hfit (j : Fin 3) : (f j).toEquiv '' P j ⊆ square 1 := by
    rw [← hs]
    exact subset_iUnion (fun k => (f k).toEquiv '' P k) j
  exact exterior_distinct_triangle_corners D R (triangle_keep_hits t) ds hstart hend f hfit a ha
    hne hi (hfinish.symm.trans hj)

include hp ht hs hd in
/-- Three distinct successors of the triangle corners already
exhaust the exterior-port budget if q=1. -/
theorem triangle_three_branches : 3 ≤ t.exteriorBranches.card := by
  classical
  let N := CellKernelFaces.next D R (triangle_keep_hits t)
  let d (i : Fin 3) := N (triangleDart t i)
  have hn (i : Fin 3) : (d i).val.1 = none :=
    (CellKernelFaces.next_owner D R (triangle_keep_hits t) _).trans (triangleDart_owner t i)
  let p (i : Fin 3) : ↥t.vertices := ⟨t.data.start (d i).val,
    (endpoint_membership D t.vertices t.exactParams (d i).val).1.2⟩
  have hm (i : Fin 3) : p i ∈ t.exteriorBranches := by
    have hc : t.data.start (triangleDart t i).val ∈ triangleCorners := by
      rw [triangleDart_start]
      exact (mem_triangleCorners _).mpr ⟨i,rfl⟩
    have hno := triangle_successor_noncorner t f hp ht hs hd _ (triangleDart_owner t i) hc
    have hb := (d i).property.resolve_left hno
    have he := exterior_ports D _ (d i).val rfl (hn i)
    exact (t.mem_exteriorBranches (p i)).mpr ⟨⟨(d i).val,rfl,hn i⟩,by
      change 0 < ports D (t.data.start (d i).val)
      omega⟩
  let e (i : Fin 3) : ↥t.exteriorBranches := ⟨p i,hm i⟩
  have hinj : Function.Injective e := by
    intro i j he
    have hstart : t.data.start (d i).val = t.data.start (d j).val :=
      congrArg (fun p : ↥t.exteriorBranches => p.val.val) he
    have heq := CellKernelFaces.face_vertex_injective D R (d i) (d j)
      ((hn i).trans (hn j).symm) hstart
    exact triangleDart_injective t
      ((CellKernelFaces.next_bijective D R (triangle_keep_hits t)
        (keep_degree_two D triangleCorners)).injective heq)
  have h := Fintype.card_le_of_injective e hinj
  simpa only [Fintype.card_fin, Fintype.card_coe] using h

end
end PolygonDissection.LeafRawTargetProfile

#print axioms PolygonDissection.LeafRawTargetProfile.triangle_three_branches
