import PolygonDissection.LeafRawTriangleKernel
import PolygonDissection.LeafRawStopsProfile

namespace PolygonDissection.LeafRawTargetProfile

open Set ProblemStatement CommonEdgeOwners TargetCornerOwnership LeafRawPlacement
open CellOwnerWitness CellFaceOrder DirectedCells GeometricSubdivision CellIncidence
open CellKernelCount CellKernelMarking CellKernelIntervals TargetBoundaryIncidence
noncomputable section

section Triangle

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

include hp ht hs hd in
theorem triangle_outer_alternates
    (hq : qCount D t.vertices = 1) (a : K) (ha : a.val.1 = none) :
    let p := t.data.start a.val
    let q := t.data.finish (intervalLast D R (triangle_keep_hits t) a.val)
    (p ∈ triangleCorners ∧ q ∉ triangleCorners) ∨
      (p ∉ triangleCorners ∧ q ∈ triangleCorners) := by
  classical
  letI : Fintype K := Fintype.ofFinite _
  let N := CellKernelFaces.next D R (triangle_keep_hits t)
  let C := Finset.univ.filter (fun a : K => a.val.1 = none ∧ t.data.start a.val ∈ triangleCorners)
  let B := Finset.univ.filter (fun a : K => a.val.1 = none ∧ t.data.start a.val ∉ triangleCorners)
  have hnc (x : K) (hx : x.val.1 = none) (hc : t.data.start x.val ∈ triangleCorners) :
      t.data.start (N x).val ∉ triangleCorners :=
    triangle_successor_noncorner t f hp ht hs hd x hx hc
  have hC : C = Finset.univ.image (triangleDart t) := by
    ext x
    simp only [C, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
    constructor
    · rintro ⟨ho, hc⟩
      obtain ⟨i,hi⟩ := (mem_triangleCorners _).mp hc
      refine ⟨i, CellKernelFaces.face_vertex_injective D R _ x ?_ ?_⟩
      · exact (triangleDart_owner t i).trans ho.symm
      · exact (triangleDart_start t i).trans hi.symm
    · rintro ⟨i,rfl⟩
      exact ⟨triangleDart_owner t i,
        (mem_triangleCorners _).mpr ⟨i,triangleDart_start t i⟩⟩
  have hC3 : C.card = 3 := by
    rw [hC, Finset.card_image_of_injective _ (triangleDart_injective t)]
    simp
  have hcb : C.image N ⊆ B := by
    rintro y hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
    obtain ⟨hxo,hxc⟩ := (Finset.mem_filter.mp hx).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      (CellKernelFaces.next_owner D R (triangle_keep_hits t) x).trans hxo,
      hnc x hxo hxc⟩
  have hBlo := Finset.card_le_card hcb
  rw [Finset.card_image_of_injective _ (CellKernelFaces.next_bijective D R
    (triangle_keep_hits t) (keep_degree_two D triangleCorners)).injective, hC3] at hBlo
  let emb (x : ↥B) : ↥t.exteriorBranches := by
    have ho := (Finset.mem_filter.mp x.property).2.1
    have hc := (Finset.mem_filter.mp x.property).2.2
    let p : ↥t.vertices := ⟨t.data.start x.val.val,t.start_mem_vertices x.val.val⟩
    have hdeg := x.val.property.resolve_left hc
    have hports := exterior_ports D _ x.val.val rfl ho
    exact ⟨p,(t.mem_exteriorBranches p).mpr ⟨⟨x.val.val,rfl,ho⟩,by
      change 0 < ports D (t.data.start x.val.val)
      omega⟩⟩
  have he : Function.Injective emb := by
    intro x y heq
    have hx := ((Finset.mem_filter.mp x.property).2).1
    have hy := ((Finset.mem_filter.mp y.property).2).1
    apply Subtype.ext
    apply CellKernelFaces.face_vertex_injective D R _ _ (hx.trans hy.symm)
    exact congrArg (fun r : ↥t.exteriorBranches => r.val.val) heq
  have hBhi := Fintype.card_le_of_injective emb he
  rw [Fintype.card_coe, Fintype.card_coe] at hBhi
  have hb := (t.one_interior_three_exterior (by simp) hq
    (triangle_three_branches t f hp ht hs hd)).1
  rw [hb] at hBhi
  have hcount : C.card = B.card := by omega
  have hfinish : t.data.start (N a).val =
      t.data.finish (intervalLast D R (triangle_keep_hits t) a.val) := by
    dsimp only [N]
    rw [CellKernelFaces.next, kernel_successor D R (triangle_keep_hits t) a, t.data.phi_endpoint]
  dsimp only
  rw [← hfinish]
  exact exterior_alternates_of_balanced D R (triangle_keep_hits t)
    (keep_degree_two D triangleCorners) (fun p => p ∈ triangleCorners) hcount hnc a ha

end Triangle

section Square

variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (s : Raw (withExterior (square 1) P))

theorem square_keep_hits : ∀ i, ∃ d : FaceCell (s.s i),
    keep s.data squareCorners (s.data.start ⟨i,d⟩) := by
  have hc : ((0,0) : Plane) ∈ squareCorners :=
    (mem_squareCorners _).mpr ⟨Or.inl rfl,Or.inl rfl⟩
  exact s.keep_hits squareCorners ⟨_,hc,(square_corner_raw s _ hc).1⟩

theorem square_outer_incident
    (hside : ∀ p q, keep s.data squareCorners p → keep s.data squareCorners q →
      ¬ TargetSideSupport.SquareCorner p → ¬ TargetSideSupport.SquareCorner q →
      ((p.1 = 0 ∧ q.1 = 0) ∨ (p.1 = 1 ∧ q.1 = 1) ∨
       (p.2 = 0 ∧ q.2 = 0) ∨ (p.2 = 1 ∧ q.2 = 1)) → p = q)
    (a : Retained s.data (keep s.data squareCorners)) (ha : a.val.1 = none) :
    TargetSideSupport.SquareCorner (s.data.start a.val) ∨
      TargetSideSupport.SquareCorner (s.data.finish
        (intervalLast s.data (keep s.data squareCorners) (square_keep_hits s) a.val)) := by
  have hX := TargetSimpleSquare.simple_unit_square
  have hext := exterior_data (square 1) hX.1.isClosed
    (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hdisX : Disjoint (square 1) (interior (withExterior (square 1) P none)) := by
    change Disjoint _ (interior ((interior (square 1))ᶜ))
    rw [hext.1]
    exact disjoint_compl_right
  have hconv : Convex ℝ (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod]
    exact (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).prod (convex_Icc (0 : ℝ) 1)
  exact square_exterior_corner_incidence s.data (keep s.data squareCorners) (square_keep_hits s)
    (fun p h => Or.inl ((mem_squareCorners p).mpr h))
    (TargetSideSupport.raw_square_clockwise s.data s.vertices s.boundary s.exactParams
      hext.2.2 hdisX hX.1.isClosed hconv) hside a ha

end Square

end
end PolygonDissection.LeafRawTargetProfile

#print axioms PolygonDissection.LeafRawTargetProfile.triangle_outer_alternates
#print axioms PolygonDissection.LeafRawTargetProfile.square_outer_incident
