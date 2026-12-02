import PolygonDissection.LeafTriangleObstruction

namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open CellOwnerWitness CellKernelCount LeafAngleDemand LeafRealAngleFiber CellAngleAccounting CellAngularFiber
open TargetCornerOwnership LeafVDAngleBalance
open scoped BigOperators Classical
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
/-- At a marked point with one actual true sector, read its angle and
its owner on the intrinsic corner type. -/
theorem sole_angle (p : Plane) [Fintype (Fiber w.data p)] (corners : Finset Plane) (c : ℤ)
    (mark : p ∈ corners) (deg : degree w.data p = 2) (sole : (trueSectors w.data p).card = 1)
    (budget : (∑ d ∈ trueSectors w.data p, shifted (sectorAngle w.data p d)) = (w.budget corners c p : ℝ)) :
    ∃ d : RealCorner (Q := Q), d.val.2 = p ∧ realAngle w.data w.cornerEquivalence d = 6-(c:ℝ) := by
  classical
  letI : Fintype (RealCorner (Q := Q)) := Fintype.ofInjective (raw w.data w.cornerEquivalence) (raw_injective w.data w.cornerEquivalence)
  let B := Finset.univ.filter (fun d : RealCorner (Q := Q) => d.val.2=p)
  have card : B.card = 1 := by
    rw [← sole,← local_degree w.data w.cornerEquivalence w.corner_coordinates p]
    exact Finset.card_filter _ _
  obtain ⟨d,hd⟩ := Finset.card_eq_one.mp card
  have hin : d ∈ B := by simp [hd]
  refine ⟨d,(Finset.mem_filter.mp hin).2,?_⟩
  have total := local_centered_sum w.data w.cornerEquivalence w.corner_coordinates p
  rw [budget] at total
  have e : (∑ d ∈ B, (realAngle w.data w.cornerEquivalence d-6)) = (w.budget corners c p:ℝ) := by
    simpa only [B,Finset.sum_filter] using total
  rw [hd,Finset.sum_singleton] at e
  simp [Raw.budget,deg,mark] at e
  linarith only [e]

variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : Fin 3 → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

theorem has_sixty_at (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))) (i : Fin 3) :
    ∃ d : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      d.val.1 = i ∧ (∃ j, d.val.2 = corner unitAreaSide j) ∧ realAngle t.data t.cornerEquivalence d = 2 := by
  classical
  obtain ⟨_,e,owns⟩ := corner_owners (by decide : 3 ≤ 3) P f ct cs
  let j := e.symm i
  let p := corner unitAreaSide j
  letI : Fintype (Fiber t.data p) := Fintype.ofFinite _
  have mark : p ∈ triangleCorners := (mem_triangleCorners _).mpr ⟨j,rfl⟩
  obtain ⟨deg,sole⟩ := triangle_corner_profile t hp ct dt f cs p mark
  obtain ⟨d,coord,angle⟩ := sole_angle t p _ 4 mark deg sole
    (triangle_budget t hp ct dt p (triangle_corner_raw t p mark).1)
  have mem : p ∈ P d.val.1 := coord ▸ (hp d.val.1).1.isClosed.frontier_subset d.property.1
  exact ⟨d,((owns j d.val.1).mp mem).symm.trans (e.apply_symm_apply _),⟨j,coord⟩,by norm_num at angle; exact angle⟩

theorem has_sixty (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))) (i : Fin 3) :
    ∃ d : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      d.val.1 = i ∧ realAngle t.data t.cornerEquivalence d = 2 := by
  obtain ⟨d,owner,_,angle⟩ := has_sixty_at t f hp ct cs dt i
  exact ⟨d,owner,angle⟩

theorem sole_square_angle (hp : ∀ i, SimplePolygon (P i))
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (p : Plane) (mark : p ∈ squareCorners) (i : Fin 3) (onlyOwner : ∀ j, p ∈ (f j).toEquiv '' P j → j = i) :
    ∃ d : RealCorner (Q := withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      d.val.1 = i ∧ d.val.2 = p ∧ realAngle s.data s.cornerEquivalence d = 3 := by
  classical
  letI : Fintype (Fiber s.data p) := Fintype.ofFinite _
  have hq (j) : SimplePolygon ((f j).toEquiv '' P j) := by
    apply ProblemNormalization.simplePolygon_image (f j).toEquiv 1 one_ne_zero _ (hp j)
    intro x y; rw [one_mul]; exact (f j).preserves x y
  have hv := (square_corner_raw s p mark).1
  have budget := square_budget s hq cs ds p hv
  obtain ⟨deg,sole⟩ := s.unique_owner_profile _ 3 (by norm_num) p hv mark i
    (fun j => (hq j).1.isClosed) onlyOwner budget
  obtain ⟨d,coord,angle⟩ := sole_angle s p _ 3 mark deg sole budget
  have mem : p ∈ (f d.val.1).toEquiv '' P d.val.1 := coord ▸ (hq _).1.isClosed.frontier_subset d.property.1
  exact ⟨d,onlyOwner _ mem,coord,by norm_num at angle; exact angle⟩

end
end PolygonDissection.LeafLengthMoment
