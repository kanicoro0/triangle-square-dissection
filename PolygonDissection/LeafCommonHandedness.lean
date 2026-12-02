import PolygonDissection.LeafRelativeInvolution

/-! If the placements all have the same handedness, the relative rotation
multipliers must generate -1. Translations and absolute orientation cancel. -/
namespace PolygonDissection.LeafAntipodalRays
open ProblemStatement LeafRawPlacement CommonEdgeOwners LeafRigidOrientation LeafRawTargetProfile
open TargetCornerOwnership
open scoped ComplexConjugate Classical
noncomputable section

def complexVector (p : Plane) : ℂ := ⟨p.1,p.2⟩
private theorem complex_inj : Function.Injective complexVector := by
  intro x y h
  exact Prod.ext (congrArg Complex.re h) (congrArg Complex.im h)

private theorem complex_neg (v : Plane) : complexVector (-v) = -complexVector v := rfl

/-- Linear action on an oriented tangent, after reversing its endpoints
for a reflected boundary traversal. -/
def phase (g : RigidMotion) : ℂˣ := Units.mk0
    (if orientation g = 1 then complexVector (colX g) else -complexVector (colX g)) (by
  have h := (orthonormal g).1
  have ne : complexVector (colX g) ≠ 0 := by
    intro eq
    have ex := congrArg Complex.re eq
    have ey := congrArg Complex.im eq
    change (colX g).1 = 0 at ex
    change (colX g).2 = 0 at ey
    rw [ex,ey] at h; norm_num at h
  split_ifs <;> simp [ne])

private theorem linear_complex (g : RigidMotion) (v : Plane) :
    complexVector (linearPart g v) =
      complexVector (colX g) * (if orientation g = 1 then complexVector v else conj (complexVector v)) := by
  obtain ⟨ha,hb,hc⟩ := orthonormal g
  have lin : linearPart g v =
      (v.1*(colX g).1+v.2*(colY g).1,v.1*(colX g).2+v.2*(colY g).2) := by
    change g.toEquiv v - g.toEquiv 0 = _
    rw [coordinate_affine g v]
    apply Prod.ext <;> dsimp [AffineSectorTransport.affine] <;> ring
  rw [lin]
  rcases RigidRayAction.columns _ _ _ _ ha hb hc with ⟨hx,hy⟩ | ⟨hx,hy⟩
  · have ho : orientation g = 1 := by
      unfold orientation AffineSectorTransport.det
      rw [hx,hy]; nlinarith only [ha]
    rw [if_pos ho]
    apply Complex.ext <;> simp [complexVector,Complex.mul_re,Complex.mul_im,hx,hy] <;> ring
  · have ho : orientation g ≠ 1 := by
      unfold orientation AffineSectorTransport.det
      rw [hx,hy]; nlinarith only [ha]
    rw [if_neg ho]
    apply Complex.ext <;> simp [complexVector,Complex.mul_re,Complex.mul_im,hx,hy] <;> ring

theorem effective_complex (g : RigidMotion) (v : Plane) :
    complexVector (effective g v) = (phase g : ℂ) *
      (if orientation g = 1 then complexVector v else conj (complexVector v)) := by
  by_cases h : orientation g = 1
  · simpa [effective,phase,h] using linear_complex g v
  · change complexVector ((if orientation g = 1 then linearPart g else (linearPart g).trans (Equiv.neg _)) v) = _
    rw [if_neg h]
    change complexVector (-(linearPart g v)) = _
    simp [phase,h,complex_neg,linear_complex]

private def multipliers (H : Subgroup ℂˣ) (read : Plane → ℂ) : Subgroup (Equiv.Perm Plane) where
  carrier g := ∃ u ∈ H, ∀ x, read (g x) = (u:ℂ)*read x
  one_mem' := ⟨1,H.one_mem,by simp⟩
  mul_mem' := by
    rintro g k ⟨u,hu,m⟩ ⟨v,hv,n⟩
    exact ⟨u*v,H.mul_mem hu hv,fun x => by rw [Equiv.Perm.mul_apply,m,n,Units.val_mul,mul_assoc]⟩
  inv_mem' := by
    rintro g ⟨u,hu,m⟩
    refine ⟨u⁻¹,H.inv_mem hu,fun x => ?_⟩
    have eq := m (g.symm x)
    rw [Equiv.apply_symm_apply] at eq
    change read (g.symm x) = (↑(u⁻¹):ℂ)*read x
    conv_rhs => rw [eq,← mul_assoc,Units.inv_mul,one_mul]

variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion) (base : A)

def phaseGroup : Subgroup ℂˣ :=
  Subgroup.closure (Set.range (fun i => phase (f i) / phase (f base)))

theorem minus_one_mem (t : Raw (withExterior (triangle unitAreaSide) P)) (path : SideReversal t f)
    (hand : ∀ i, orientation (f i) = orientation (f base)) : (-1 : ℂˣ) ∈ phaseGroup f base := by
  let read (x : Plane) := complexVector (effective (f base) x)
  let H := phaseGroup f base
  have incl : relativeGroup f base ≤ multipliers H read := by
    apply (Subgroup.closure_le _).mpr
    rintro g ⟨i,rfl⟩
    refine ⟨phase (f i)/phase (f base),Subgroup.subset_closure ⟨i,rfl⟩,fun x => ?_⟩
    change complexVector (effective (f base) ((effective (f base)).symm (effective (f i) x))) = _
    rw [Equiv.apply_symm_apply]
    change complexVector (effective (f i) x) = _ * complexVector (effective (f base) x)
    rw [effective_complex,effective_complex,hand i,Units.val_div_eq_div_val]
    field_simp
    split_ifs <;> ring
  obtain ⟨i,j,ne,g,hg,flip⟩ := reverses_triangle f base t path
  obtain ⟨u,hu,m⟩ := incl hg
  let x := corner unitAreaSide j - corner unitAreaSide i
  let v := unitVec x
  have hm : mag x = unitAreaSide := by
    change Real.sqrt (sqDist _ _) = _; rw [corner_dist _ _ _ ne.symm,Real.sqrt_sq unit_side_pos.le]
  have nx : x ≠ 0 := by intro h; exact unit_side_pos.ne (by simpa [h,mag] using hm)
  have nv : v ≠ 0 := by simpa [v,unitVec,hm,unit_side_pos.ne'] using nx
  have hz : effective (f base) 0 = 0 := by
    simpa [imageDelta] using effective_delta (f base) 0 0 (0:ℝ)
  have rn : read v ≠ 0 := by
    intro h
    apply nv
    apply (effective (f base)).injective
    rw [hz]
    exact complex_inj (h.trans (by rfl))
  have neg : read (-v) = -read v := by
    change complexVector (effective (f base) (-v)) = - complexVector (effective (f base) v)
    simp [effective_complex,complex_neg]
    split_ifs <;> simp
  have eq := m v
  change g v = -v at flip
  rw [flip,neg] at eq
  have val : (u:ℂ) = -1 := mul_right_cancel₀ rn (eq.symm.trans (neg_one_mul _).symm)
  have e : u = -1 := Units.ext val
  rwa [← e]

end
end PolygonDissection.LeafAntipodalRays
#print axioms PolygonDissection.LeafAntipodalRays.minus_one_mem
