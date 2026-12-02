import PolygonDissection.LeafDirectionalBoundary

namespace PolygonDissection.LeafDirectionalBoundary
open Set ProblemStatement LeafRawPlacement CommonEdgeOwners LeafProjectedArea LeafRigidOrientation
open LeafRawTargetProfile TargetCornerOwnership
open scoped BigOperators Classical
noncomputable section

def negative (F : Valuation) : Valuation :=
  ⟨fun x => - F.val x,fun k x => by simp [F.scale]⟩

private def halfPoint (p : Plane) : Plane := (1-p.1,1-p.2)
private theorem half_twice (p : Plane) : halfPoint (halfPoint p) = p := by simp [halfPoint]
private def half : RigidMotion where
  toEquiv := ⟨halfPoint,halfPoint,half_twice,half_twice⟩
  preserves x y := by unfold halfPoint sqDist; dsimp; ring

private theorem half_exterior :
    half.toEquiv '' (interior (square 1))ᶜ = (interior (square 1))ᶜ := by
  have inside (p : Plane) : halfPoint p ∈ interior (square 1) ↔ p ∈ interior (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod,interior_prod_eq,interior_Icc]
    change ((0 < 1-p.1 ∧ 1-p.1 < 1) ∧ 0 < 1-p.2 ∧ 1-p.2 < 1) ↔ _
    change _ ↔ ((0 < p.1 ∧ p.1 < 1) ∧ 0 < p.2 ∧ p.2 < 1)
    constructor <;> rintro ⟨⟨a,b⟩,c,d⟩ <;> refine ⟨⟨?_,?_⟩,?_,?_⟩ <;> linarith
  ext p
  constructor
  · rintro ⟨q,hq,rfl⟩; exact fun h => hq ((inside q).mp h)
  · intro hp; exact ⟨halfPoint p,fun h => hp ((inside p).mp h),half_twice _⟩

private theorem half_move (F : Valuation) : transports F (negative F) half := by
  have ho : orientation half = 1 := by
    norm_num [orientation,AffineSectorTransport.det,colX,colY,half,halfPoint]
  intro p q
  rw [if_pos ho]
  have h : halfPoint q - halfPoint p = p-q := by apply Prod.ext <;> dsimp [halfPoint] <;> ring
  change - F.val (halfPoint q - halfPoint p) = chord F p q
  rw [h]; change -chord F q p = chord F p q; rw [reverse,neg_neg]

variable {A : Type*} [Fintype A] {P U : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) U))

theorem square_zero (F : Valuation)
    (cs : ∀ k, IsClosed (withExterior (square 1) U k))
    (rs : ∀ k, closure (interior (withExterior (square 1) U k)) = withExterior (square 1) U k) :
    face s F none = 0 := by
  have h := transport s s F (negative F) half none none cs rs cs rs half_exterior (half_move F)
  have n : face s (negative F) none = -face s F none := by simp [face,chord,negative,Finset.sum_neg_distrib]
  rw [n] at h; linarith

def triangleTest (F : Valuation) : Prop := ∀ i j : Fin 3, i ≠ j →
  chord F (corner unitAreaSide i) (corner unitAreaSide j) = unitAreaSide ∨
  chord F (corner unitAreaSide i) (corner unitAreaSide j) = -unitAreaSide

theorem three_signs (V : Plane → Plane → ℝ) (m : ℝ) (hm : 0 < m)
    (test : ∀ i j : Fin 3, i ≠ j → V (corner unitAreaSide i) (corner unitAreaSide j) = m ∨
      V (corner unitAreaSide i) (corner unitAreaSide j) = -m) : edgeFace t V none ≠ 0 := by
  classical
  let e := exteriorNumbering t
  let z (d : Exterior t) := V (t.edges.p d.val) (t.edges.q d.val)
  have signs (i : Fin 3) : z (e i) = m ∨ z (e i) = -m := by
    let j := e.symm (exteriorNext t (e i))
    have ne : i ≠ j := by
      intro eq
      exact exteriorNext_ne t _ (by rw [← e.apply_symm_apply (exteriorNext t (e i))]; exact congrArg e eq.symm)
    have hp : t.edges.p (e i).val = corner unitAreaSide i := exteriorDart_start t i
    have hq : t.edges.q (e i).val = corner unitAreaSide j := by
      have he := congrArg (fun d : Exterior t => t.data.start d.val.val) (e.apply_symm_apply (exteriorNext t (e i)))
      exact he.symm.trans (exteriorDart_start t j)
    simpa only [z,hp,hq] using test i j ne
  change (∑ d, z d) ≠ 0
  rw [← e.sum_comp z,Fin.sum_univ_three]
  rcases signs 0 with h|h <;> rcases signs 1 with k|k <;> rcases signs 2 with g|g <;>
    rw [h,k,g] <;> linarith [hm]

theorem triangle_nonzero (F : Valuation) (test : triangleTest F) : face t F none ≠ 0 :=
  three_signs t (chord F) _ unit_side_pos test

variable (f : A → RigidMotion)
variable (s' : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
include s' in
theorem impossible_of_transport (F G : Valuation) (test : triangleTest F)
    (move : ∀ i, transportsOn t F G (f i) (some i))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) : False := by
  have hq (i : A) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro x y; rw [one_mul]; exact (f i).preserves x y
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have pieces (i : A) : face s' G (some i) = face t F (some i) :=
    transport_on t s' F G (f i) _ _ tc tr sc sr rfl (move i)
  have h := balance s' G
  simp_rw [pieces] at h
  rw [square_zero s' G sc sr,zero_add] at h
  have ht := balance t F
  rw [h,add_zero] at ht
  exact triangle_nonzero t F test ht
end
end PolygonDissection.LeafDirectionalBoundary
#print axioms PolygonDissection.LeafDirectionalBoundary.impossible_of_transport
