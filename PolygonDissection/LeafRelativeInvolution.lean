import PolygonDissection.LeafRelativeRayGroup
import PolygonDissection.LeafRigidFiniteOrder

/-! A relative linear symmetry reversing a nonzero direction in the plane
is itself an involution. This retains the direction even in the mirror case. -/
namespace PolygonDissection.LeafAntipodalRays
open ProblemStatement LeafRigidOrientation LeafRawPlacement CommonEdgeOwners TargetCornerOwnership
open LeafRawTargetProfile
open scoped Classical
noncomputable section

private def pointed : Subgroup (Equiv.Perm Plane) where
  carrier g := g 0 = 0 ∧ ∀ x y, sqDist (g x) (g y) = sqDist x y
  one_mem' := ⟨rfl,fun _ _ => rfl⟩
  mul_mem' := by
    rintro a b ⟨ha,ia⟩ ⟨hb,ib⟩
    exact ⟨by change a (b 0) = 0; rw [hb,ha],fun x y => (ia _ _).trans (ib x y)⟩
  inv_mem' := by
    rintro g ⟨hz,hi⟩
    exact ⟨by change g.symm 0 = 0; exact g.symm_apply_eq.mpr hz.symm,fun x y => by
      simpa only [Equiv.apply_symm_apply] using (hi (g.symm x) (g.symm y)).symm⟩

private theorem neg_dist (x y : Plane) : sqDist (-x) (-y) = sqDist x y := by
  unfold sqDist; dsimp; ring

private theorem effective_mem (g : RigidMotion) : effective g ∈ pointed := by
  have z : linearPart g 0 = 0 := by change g.toEquiv 0-g.toEquiv 0 = 0; abel
  have iso (x y : Plane) : sqDist (linearPart g x) (linearPart g y) = sqDist x y := by
    rw [← g.preserves x y]
    change sqDist (g.toEquiv x-g.toEquiv 0) (g.toEquiv y-g.toEquiv 0) = _
    unfold sqDist; dsimp; ring
  by_cases ho : orientation g = 1
  · rw [effective,if_pos ho]; exact ⟨z,iso⟩
  · rw [effective,if_neg ho]
    exact ⟨by change -(linearPart g 0) = 0; simp [z],fun x y => (neg_dist _ _).trans (iso x y)⟩

private theorem pointed_square {g : Equiv.Perm Plane} (hm : g ∈ pointed) {v : Plane}
    (nv : v ≠ 0) (hv : g v = -v) : g^2 = 1 := by
  obtain ⟨hz,iso⟩ := hm
  let F : RigidMotion := ⟨g,iso⟩
  let S : RigidMotion := ⟨g.trans (Equiv.neg _),fun x y => (neg_dist _ _).trans (iso x y)⟩
  have neg (x : Plane) : g (-x) = -(g x) := by
    have h := linear_delta F 0 x (-1)
    change (g ((-1:ℝ) • (x-0))-g 0) = (-1:ℝ) • (g x-g 0) at h
    simpa [hz] using h
  have fix := LeafRigidFiniteOrder.square_identity S 0 v nv.symm
    (by change -(g 0) = 0; simp [hz]) (by change -(g v) = v; simp [hv])
  ext x : 1
  have h := Equiv.congr_fun fix x
  change -(g (-(g x))) = x at h
  simpa only [neg,neg_neg] using h

variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion) (base : A)
theorem involution_of_reversal (t : Raw (withExterior (triangle unitAreaSide) P)) (path : SideReversal t f) :
    ∃ i j : Fin 3, i ≠ j ∧ ∃ g ∈ relativeGroup f base,
      g ≠ 1 ∧ g^2 = 1 ∧
        let v := unitVec (corner unitAreaSide j - corner unitAreaSide i)
        g v = -v := by
  obtain ⟨i,j,ne,g,hg,flip⟩ := reverses_triangle f base t path
  let v := corner unitAreaSide j - corner unitAreaSide i
  have hm : mag v = unitAreaSide := by
    change Real.sqrt (sqDist (corner unitAreaSide j) (corner unitAreaSide i)) = _
    rw [corner_dist _ _ _ ne.symm,Real.sqrt_sq unit_side_pos.le]
  have nz : v ≠ 0 := by rintro h; exact unit_side_pos.ne (by simpa [h,mag] using hm)
  have nu : unitVec v ≠ 0 := by simpa [unitVec,hm,unit_side_pos.ne'] using nz
  have contained : relativeGroup f base ≤ pointed := by
    apply (Subgroup.closure_le pointed).mpr
    rintro g ⟨k,rfl⟩
    exact pointed.mul_mem (pointed.inv_mem (effective_mem (f base))) (effective_mem (f k))
  have nonid : g ≠ 1 := by
    intro hid
    change g (unitVec v) = -(unitVec v) at flip
    rw [hid,Equiv.Perm.one_apply] at flip
    apply nu
    apply Prod.ext
    · have h := congrArg Prod.fst flip; change (unitVec v).1 = -(unitVec v).1 at h; change _ = (0:ℝ); linarith
    · have h := congrArg Prod.snd flip; change (unitVec v).2 = -(unitVec v).2 at h; change _ = (0:ℝ); linarith
  exact ⟨i,j,ne,g,hg,nonid,pointed_square (contained hg) nu flip,flip⟩
end
end PolygonDissection.LeafAntipodalRays
#print axioms PolygonDissection.LeafAntipodalRays.involution_of_reversal
