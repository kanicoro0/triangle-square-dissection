import PolygonDissection.LeafAffineLineBalance
import PolygonDissection.RationalDirectionField
import PolygonDissection.TargetScaleFunctional
import PolygonDissection.LeafActualGridField

/-! Separate the two target length scales before testing signed affine
line orbits. Parallel supporting lines can no longer be identified freely. -/
namespace PolygonDissection.LeafAffineLineBalance
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea
open LeafDirectionalBoundary LeafRawTargetProfile TargetCornerOwnership LeafTrueRuns
open scoped BigOperators Classical
noncomputable section

private abbrev K := RationalDirectionField.field

private theorem sqrt_two_mem : Real.sqrt 2 ∈ K := by
  have h := (RationalDirectionField.trig (1/4)).1
  rw [show ((1/4 : ℚ):ℝ)*Real.pi = Real.pi/4 by norm_num; ring,Real.cos_pi_div_four] at h
  simpa using K.mul_mem h (show (2:ℝ) ∈ K from by convert K.add_mem K.one_mem K.one_mem using 1 <;> norm_num)

private theorem separate : ∃ L : ℝ →+ ℝ, L unitAreaSide = 1 ∧ ∀ x ∈ K, L x = 0 := by
  obtain ⟨l,h1,ha⟩ := RationalAngleScales.target_functional K unitAreaSide
    (RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth)
  let L := K.subtype.toAddMonoidHom.comp l.toAddMonoidHom
  refine ⟨L,?_,?_⟩
  · change (l unitAreaSide : ℝ) = 1; rw [ha]; rfl
  · intro x hx
    let k : K := ⟨x,hx⟩
    have eq := l.map_smul k (1:ℝ)
    have hz : l x = 0 := by simpa [Subfield.smul_def,k,h1] using eq
    change (l x : ℝ) = 0; rw [hz]; rfl

private theorem square_length {p q : Plane} (hp : p ∈ squareCorners) (hq : q ∈ squareCorners) :
    LeafAntipodalRays.mag (q-p) ∈ K := by
  obtain ⟨a,b⟩ := (mem_squareCorners _).mp hp
  obtain ⟨c,d⟩ := (mem_squareCorners _).mp hq
  change Real.sqrt ((q.1-p.1)^2+(q.2-p.2)^2) ∈ K
  rcases a with h|h <;> rcases b with i|i <;> rcases c with j|j <;> rcases d with k|k <;>
    norm_num [h,i,j,k] <;> first | exact sqrt_two_mem | exact K.zero_mem | exact K.one_mem

variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : A → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

def SideReversal : Prop := ∃ i j : Fin 3, i ≠ j ∧
  let p := corner unitAreaSide i
  let v := corner unitAreaSide j - p
  Connected f (LeafAntipodalRays.actualEdge t) (false,p,v) (false,p,-v)

include s in
theorem of_placements (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    SideReversal t f := by
  classical
  by_contra no
  let U := LeafAntipodalRays.actualEdge t
  obtain ⟨L,ha,kill⟩ := separate
  let V (side : Bool) (p q : Plane) := L (edgeValue f U side p q)
  have bal {Q : Option A → Set Plane} (w : Raw Q) (side : Bool) :
      edgeFace w (V side) none + ∑ i, edgeFace w (V side) (some i) = 0 := by
    apply balance_rule
    · intro p q; exact (congrArg L (reverse f U side p q)).trans (map_neg L _)
    · intro p q r k hx hy; exact (congrArg L (prune f U side p q r k hx hy)).trans (map_sub L _ _)
  have hq (i : A) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro x y; rw [one_mul]; exact (f i).preserves x y
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have eq (i : A) : edgeFace s (V true) (some i) = edgeFace t (V false) (some i) := by
    apply transport_rule t s _ _ (f i) (some i) (some i) tc tr sc sr rfl
    intro x
    have h := congrArg L (transport_value f U i _ _ ⟨x,rfl,rfl⟩)
    simpa only [apply_ite L] using h
  have hz : edgeFace s (V true) none = 0 := by
    apply Finset.sum_eq_zero
    intro d _
    let p := s.edges.p d.val
    let q := s.edges.q d.val
    have hp : p ∈ squareCorners := (square_stop_iff s d.val.val d.property).mp d.val.property
    let e := nextTrue s.data d.val
    have he : e.val.1 = none := (nextTrue_owner s.data d.val).trans d.property
    have hq : q ∈ squareCorners := (square_stop_iff s e.val he).mp e.property
    apply kill
    change sign f U true p (q-p) * LeafAntipodalRays.mag (q-p) ∈ K
    apply K.mul_mem _ (square_length hp hq)
    rcases alternative f U true p (q-p) with h|h|h <;> rw [h] <;> first | exact K.zero_mem | exact K.one_mem | exact K.neg_mem K.one_mem
  have ht : edgeFace t (V false) none ≠ 0 := by
    apply three_signs t _ 1 (by norm_num)
    intro i j hij
    let p := corner unitAreaSide i
    let v := corner unitAreaSide j-p
    have ng : ¬ Connected f U (false,p,v) (false,p,-v) := fun path => no ⟨i,j,hij,path⟩
    have hm : LeafAntipodalRays.mag v = unitAreaSide := by
      change Real.sqrt (sqDist (corner unitAreaSide j) p) = _
      rw [corner_dist _ _ _ hij.symm,Real.sqrt_sq unit_side_pos.le]
    change L (sign f U false p v * LeafAntipodalRays.mag v) = 1 ∨ L (sign f U false p v * LeafAntipodalRays.mag v) = -1
    rcases nonzero_sign f U false p v ng with h|h <;> simp [h,hm,ha,one_mul,neg_one_mul]
  have tBal := bal t false
  have sBal := bal s true
  simp_rw [eq] at sBal
  rw [hz,zero_add] at sBal
  rw [sBal,add_zero] at tBal
  exact ht tBal

end
end PolygonDissection.LeafAffineLineBalance
#print axioms PolygonDissection.LeafAffineLineBalance.of_placements
