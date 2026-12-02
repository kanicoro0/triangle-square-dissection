import PolygonDissection.LeafOwnerAnglePeriod
import PolygonDissection.LeafFieldAngleExclusion

/-! A single exceptional true angle cannot exhaust one owner's
angle budget modulo an additive group containing the unit. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open LeafRealAngleFiber LeafVDAngleBalance
open scoped BigOperators Classical
noncomputable section
variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P))

def ExceptionalAt (i : Fin 3) (K : Subfield ℝ)
    (c : RealCorner (Q := withExterior (triangle unitAreaSide) P)) : Prop :=
  c.val.1 = i ∧ realAngle t.data t.cornerEquivalence c ∉ angleUnits K

theorem second_exception_any_field (i : Fin 3) (K : Subfield ℝ)
    {c} (hc : ExceptionalAt t i K c) : ∃ d, c ≠ d ∧ ExceptionalAt t i K d := by
  classical
  let C := RealCorner (Q := withExterior (triangle unitAreaSide) P)
  letI : Fintype C := Fintype.ofInjective (raw t.data t.cornerEquivalence) (raw_injective t.data t.cornerEquivalence)
  let H := angleUnits K
  let z (d : C) := if d.val.1 = i then realAngle t.data t.cornerEquivalence d - 6 else 0
  obtain ⟨k,period⟩ := LeafOwnerAnglePeriod.intrinsic_period_twelve t i
  have six : (6:ℝ) ∈ H := by
    change (((6:ℝ)*(Real.pi/6) : ℝ) : Real.Angle) ∈ CellFieldPhase.phases K
    rw [show (6:ℝ)*(Real.pi/6) = Real.pi by ring]
    exact CellFieldPhase.pi_mem K
  have twelve : (12:ℝ) ∈ H := by convert H.add_mem six six using 1 <;> norm_num
  have hsum : (∑ d, z d) ∈ H := by
    change (∑ d : C, z d) = ((12*k : ℤ) : ℝ) at period
    rw [period,Int.cast_mul]
    simpa [zsmul_eq_mul,mul_comm] using H.zsmul_mem twelve k
  by_contra! unique
  have good (d : C) (hd : d ≠ c) : z d ∈ H := by
    by_cases hi : d.val.1 = i
    · have ha : realAngle t.data t.cornerEquivalence d ∈ H := by
        by_contra exc
        exact unique d hd.symm ⟨hi,exc⟩
      simpa only [z,if_pos hi] using H.sub_mem ha six
    · simp [z,hi,H.zero_mem]
  have rest : (∑ d ∈ Finset.univ.erase c, z d) ∈ H :=
    H.sum_mem (fun d hd => good d (Finset.mem_erase.mp hd).1)
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ c)] at hsum
  have hz : z c ∈ H := by simpa using H.sub_mem hsum rest
  have hcent : realAngle t.data t.cornerEquivalence c - 6 ∈ H := by simpa [z,hc.1] using hz
  exact hc.2 (by simpa using H.add_mem hcent six)

theorem second_exception (i : Fin 3) (K : Subfield ℝ) (_unit : (1:ℝ) ∈ angleUnits K)
    {c} (hc : ExceptionalAt t i K c) : ∃ d, c ≠ d ∧ ExceptionalAt t i K d :=
  second_exception_any_field t i K hc

end
end PolygonDissection.LeafLengthMoment
