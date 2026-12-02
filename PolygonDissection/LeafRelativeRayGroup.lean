import PolygonDissection.LeafActualAntipode

/-! Forget which edges occur in the actual graph. Any antipodal path
then gives a word in the relative linear parts, for arbitrary handedness. -/
namespace PolygonDissection.LeafAntipodalRays
open ProblemStatement LeafRigidOrientation LeafRawPlacement CommonEdgeOwners TargetCornerOwnership
open scoped Classical
noncomputable section

def linearPart (g : RigidMotion) : Equiv.Perm Plane where
  toFun x := g.toEquiv x - g.toEquiv 0
  invFun x := g.toEquiv.symm (x+g.toEquiv 0)
  left_inv x := by simp
  right_inv x := by simp

def effective (g : RigidMotion) : Equiv.Perm Plane :=
  if orientation g = 1 then linearPart g else (linearPart g).trans (Equiv.neg _)

theorem linear_delta (g : RigidMotion) (p q : Plane) (k : ℝ) :
    linearPart g (k • (q-p)) = k • (g.toEquiv q-g.toEquiv p) := by
  change g.toEquiv (k • (q-p))-g.toEquiv 0 = _
  rw [coordinate_affine g (k • (q-p)),coordinate_affine g q,coordinate_affine g p]
  apply Prod.ext <;> dsimp [AffineSectorTransport.affine] <;> ring

theorem effective_delta (g : RigidMotion) (p q : Plane) (k : ℝ) :
    effective g (k • (q-p)) = k • imageDelta g p q := by
  by_cases h : orientation g = 1
  · simpa [effective,imageDelta,h] using linear_delta g p q k
  · simp [effective,imageDelta,h,linear_delta,← smul_neg]

def unitVec (v : Plane) : Plane := (mag v)⁻¹ • v

private theorem unit_scale (v : Plane) (k : ℝ) (hk : 0 < k) : unitVec (k • v) = unitVec v := by
  simp [unitVec,scaled_mag,abs_of_pos hk,smul_smul,ne_of_gt hk,mul_assoc,mul_left_comm,mul_comm]

private theorem mag_image (g : RigidMotion) (p q : Plane) : mag (imageDelta g p q) = mag (q-p) := by
  have eq (x y : Plane) : mag (g.toEquiv x-g.toEquiv y) = mag (x-y) := congrArg Real.sqrt (g.preserves x y)
  unfold imageDelta
  split_ifs
  · exact eq _ _
  · rw [eq]
    simpa using scaled_mag (-1) (q-p)

private theorem effective_unit (g : RigidMotion) (p q : Plane) (k : ℝ) :
    effective g (unitVec (k • (q-p))) = unitVec (k • imageDelta g p q) := by
  simp only [unitVec,scaled_mag,mag_image,smul_smul,effective_delta]

variable {A : Type*} (f : A → RigidMotion) (base : A)
def relativeGroup : Subgroup (Equiv.Perm Plane) :=
  Subgroup.closure (Set.range (fun i => (effective (f i)).trans (effective (f base)).symm))

private def readRay (r : Ray) : Plane :=
  if r.1 then (effective (f base)).symm (unitVec r.2) else unitVec r.2

theorem group_word {used : A → Plane → Plane → Prop} {r s : Ray} (path : Connected f used r s) :
    ∃ g ∈ relativeGroup f base, g (readRay f base r) = readRay f base s := by
  induction path with
  | rel x y step =>
    cases step with
    | scale s v k hk => exact ⟨1,(relativeGroup f base).one_mem,by simp [readRay,unit_scale _ _ hk]⟩
    | move i p q h k =>
      refine ⟨(effective (f i)).trans (effective (f base)).symm,Subgroup.subset_closure ⟨i,rfl⟩,?_⟩
      simp [readRay,effective_unit]
  | refl x => exact ⟨1,(relativeGroup f base).one_mem,rfl⟩
  | symm x y _ ih =>
    obtain ⟨g,hg,eq⟩ := ih
    exact ⟨g⁻¹,(relativeGroup f base).inv_mem hg,by rw [← eq]; exact g.symm_apply_apply _⟩
  | trans x y z _ _ left right =>
    obtain ⟨g,hg,eq⟩ := left
    obtain ⟨k,hk,eq'⟩ := right
    exact ⟨k*g,(relativeGroup f base).mul_mem hk hg,by rw [Equiv.Perm.mul_apply,eq,eq']⟩

theorem reverses_triangle {P : A → Set Plane} [Fintype A]
    (t : Raw (withExterior (triangle unitAreaSide) P)) (h : SideReversal t f) :
    ∃ i j : Fin 3, i ≠ j ∧ ∃ g ∈ relativeGroup f base,
      let v := unitVec (corner unitAreaSide j - corner unitAreaSide i)
      g v = -v := by
  obtain ⟨i,j,ne,path⟩ := h
  obtain ⟨g,hg,eq⟩ := group_word f base path
  refine ⟨i,j,ne,g,hg,?_⟩
  have neg (v : Plane) : unitVec (-v) = -unitVec v := by
    have hm : mag (-v) = mag v := by simpa using scaled_mag (-1) v
    simp [unitVec,hm]
  simpa only [readRay,Bool.false_eq_true,if_false,neg] using eq

end
end PolygonDissection.LeafAntipodalRays
#print axioms PolygonDissection.LeafAntipodalRays.reverses_triangle
