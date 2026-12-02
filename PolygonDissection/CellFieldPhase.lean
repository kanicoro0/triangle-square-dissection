import PolygonDissection.CellGridPropagation

/-! Normalized directions over a real subfield form a group of angles.
A cell subdivision whose turns belong to the group needs one exterior seed. -/
namespace PolygonDissection.CellFieldPhase
open AffineSectorTransport CellGridPropagation CellAngularFiber CellOwnerWitness LeafAngleSupply DirectedAngle
open scoped ComplexConjugate
noncomputable section

def phases (K : Subfield ℝ) : AddSubgroup Real.Angle where
  carrier := {a | a.cos ∈ K ∧ a.sin ∈ K}
  zero_mem' := by simp [K.one_mem,K.zero_mem]
  add_mem' := by
    rintro a b ⟨ac,as'⟩ ⟨bc,bs⟩
    exact ⟨(Real.Angle.cos_add a b) ▸ K.sub_mem (K.mul_mem ac bc) (K.mul_mem as' bs),
      (Real.Angle.sin_add a b) ▸ K.add_mem (K.mul_mem as' bc) (K.mul_mem ac bs)⟩
  neg_mem' := by rintro a ⟨hc,hs⟩; simpa using And.intro hc (K.neg_mem hs)

def RayOver (K : Subfield ℝ) (z : ℂ) : Prop := (Complex.arg z : Real.Angle) ∈ phases K

theorem pi_mem (K : Subfield ℝ) : (Real.pi : Real.Angle) ∈ phases K := by
  change Real.cos _ ∈ K ∧ Real.sin _ ∈ K; simp [K.one_mem,K.zero_mem]

theorem ray_neg {K : Subfield ℝ} {z : ℂ} (nz : z ≠ 0) (h : RayOver K z) : RayOver K (-z) := by
  unfold RayOver; rw [Complex.arg_neg_coe_angle nz]; exact (phases K).add_mem h (pi_mem K)

theorem multiplier {K : Subfield ℝ} {q z : ℂ} (nq : q ≠ 0) (nz : z ≠ 0)
    (h : RayOver K z) (im : RayOver K (q*z) ∨ RayOver K (q*conj z)) : RayOver K q := by
  unfold RayOver at *
  rcases im with im|im
  · rw [Complex.arg_mul_coe_angle nq nz] at im
    simpa using (phases K).sub_mem im h
  · rw [Complex.arg_mul_coe_angle nq (by simpa using nz),Complex.arg_conj_coe_angle] at im
    simpa using (phases K).add_mem im h

variable {I : Type*} [Fintype I] {n : I → ℕ} {v : ∀ i, Fin (n i) → Plane}
  {s : ∀ i, Fin (n i) → Finset ℝ} {Q : I → Set Plane} (D : DirectedCells.Data n v s Q)

theorem all_rays (K : Subfield ℝ)
    (rot : ∀ a b, D.start a = D.start b → ∃ m : ℕ, ((D.rho : _ → _)^[m]) a = b)
    (reach : ∀ a b, Relation.ReflTransGen (fun p q : Plane => ∃ d, D.start d = p ∧ D.finish d = q)
      (D.start a) (D.start b))
    (angles : ∀ d, (rawAngle D d : Real.Angle) ∈ phases K)
    (seed : Occurrence n s) (hs : RayOver K (ray D seed)) : ∀ d, RayOver K (ray D d) := by
  refine propagate_darts D (fun d => RayOver K (ray D d)) reach ?_ ?_ seed hs
  · intro a b he ha
    obtain ⟨m,hm⟩ := rot a b he
    rw [← hm]
    clear hm
    induction m with
    | zero => exact ha
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      let x := ((D.rho : _ → _)^[m]) a
      have h := angles (D.rho x)
      change (turn (ray D (D.rho x)) (ray D (D.rho.symm (D.rho x))) : Real.Angle) ∈ _ at h
      rw [Equiv.symm_apply_apply,turn_coe] at h
      simpa only [x,sub_sub_cancel] using (phases K).sub_mem ih h
  · intro d hd
    rw [twin_ray]; exact ray_neg (ray_ne D d) hd

end
end PolygonDissection.CellFieldPhase
