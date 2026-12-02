import PolygonDissection.LeafLengthMoment
import PolygonDissection.TargetSideSupport

namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement LeafRawPlacement LeafRawTargetProfile LeafProjectedArea
open CommonEdgeOwners LeafAffineLineBalance LeafAntipodalRays TargetCornerOwnership
open LeafDirectionalBoundary LeafTrueRuns OrientedArea
open scoped BigOperators Classical
noncomputable section

variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (s : Raw (withExterior (square 1) P))
theorem square_edge_length (d : FaceStops s none) : mag (s.edges.q d.val-s.edges.p d.val) = 1 := by
  let p := s.edges.p d.val
  let q := s.edges.q d.val
  have hp := (square_stop_iff s d.val.val d.property).mp d.val.property
  let e := nextTrue s.data d.val
  have he : e.val.1 = none := (nextTrue_owner s.data d.val).trans d.property
  have hq := (square_stop_iff s e.val he).mp e.property
  obtain ⟨a,b⟩ := (mem_squareCorners p).mp hp
  obtain ⟨c,d'⟩ := (mem_squareCorners q).mp hq
  have ht := (onOwner s none).edge d
  change LeafTrueEdges.trueEdge (withExterior (square 1) P none) p q at ht
  have fr := (exterior_data _ TargetSimpleSquare.simple_unit_square.1.isClosed
    (SimplePolygonLocal.simple_polygon_regular_closed _ TargetSimpleSquare.simple_unit_square)).2.2
  have mid : GeometricSubdivision.edgePoint p q (1/2) ∈ frontier (square 1) := by
    rw [← fr]
    apply ht.2.2.2.1
    refine ⟨1/2,1/2,by norm_num,by norm_num,by norm_num,?_⟩
    apply Prod.ext <;> dsimp [GeometricSubdivision.edgePoint] <;> ring
  have side := TargetSideSupport.square_frontier_side 1 _ mid
  have ne := ht.1
  change Real.sqrt ((q.1-p.1)^2+(q.2-p.2)^2) = 1
  rcases a with a|a <;> rcases b with b|b <;> rcases c with c|c <;> rcases d' with d'|d' <;>
    norm_num [GeometricSubdivision.edgePoint,a,b,c,d'] at side ⊢ <;>
    exact (ne (Prod.ext (by rw [a,c]) (by rw [b,d']))).elim

variable (t : Raw (withExterior (triangle unitAreaSide) P))
theorem triangle_edge_length (d : FaceStops t none) :
    mag (t.edges.q d.val-t.edges.p d.val) = unitAreaSide := by
  obtain ⟨i,hi⟩ := (mem_triangleCorners _).mp
    ((triangle_stop_iff t d.val.val d.property).mp d.val.property)
  let e := nextTrue t.data d.val
  have he : e.val.1 = none := (nextTrue_owner t.data d.val).trans d.property
  obtain ⟨j,hj⟩ := (mem_triangleCorners _).mp ((triangle_stop_iff t e.val he).mp e.property)
  change t.edges.p d.val = corner unitAreaSide i at hi
  change t.edges.q d.val = corner unitAreaSide j at hj
  have ne : j ≠ i := by
    intro eq
    exact ((onOwner t none).edge d).1 (hi.trans (eq ▸ hj).symm)
  change Real.sqrt (sqDist (t.edges.q d.val) (t.edges.p d.val)) = _
  rw [hi,hj,corner_dist _ _ _ ne,Real.sqrt_sq unit_side_pos.le]

def shoe {Q : Option A → Set Plane} (w : Raw Q) (i : Option A) := edgeFace w (wedge (K := ℝ)) i

theorem uniform_moment {Q : Option A → Set Plane} (w : Raw Q) (i : Option A) (L : ℝ →+ ℝ)
    (z : Plane) (m : ℝ) (len : ∀ d : FaceStops w i, mag (w.edges.q d.val-w.edges.p d.val) = m) :
    edgeFace w (edge L z) i = L m / m * shoe w i := by
  classical
  let p (d : FaceStops w i) := w.edges.p d.val
  let q (d : FaceStops w i) := w.edges.q d.val
  let perm : Equiv.Perm (FaceStops w i) := (LeafTruePermutation.truePerm w.data).subtypeEquiv
    (fun x => by change x.val.1 = i ↔ (nextTrue w.data x).val.1 = i; rw [nextTrue_owner])
  have cyc : (∑ d, wedge (q d) z) = ∑ d, wedge (p d) z :=
    Equiv.sum_comp perm (fun d => wedge (p d) z)
  have calcEdge (d : FaceStops w i) : edge L z (p d) (q d) =
      L m / m * (wedge (p d) (q d) + wedge (q d) z - wedge (p d) z) := by
    rw [edge,moment,len d]
    dsimp [score,AffineSectorTransport.det,wedge]; ring
  change (∑ d, edge L z (p d) (q d)) = _
  simp_rw [calcEdge]
  rw [← Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_add_distrib,cyc,add_sub_cancel_right]; rfl

theorem triangle_shoe_ne : shoe t none ≠ 0 := by
  classical
  apply triangle_exterior_sum_ne_zero t id
  · simp [corner]
  · have h := unit_side_pos; norm_num [corner,wedge]; positivity

theorem triangle_moment_ne (L : ℝ →+ ℝ) (z : Plane) (hL : L unitAreaSide ≠ 0) :
    edgeFace t (edge L z) none ≠ 0 := by
  rw [uniform_moment t none L z _ (triangle_edge_length t)]
  exact mul_ne_zero (div_ne_zero hL unit_side_pos.ne') (triangle_shoe_ne t)

end
end PolygonDissection.LeafLengthMoment
