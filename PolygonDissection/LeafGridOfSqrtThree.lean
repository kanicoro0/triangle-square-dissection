import PolygonDissection.LeafFieldAngleExclusion

namespace PolygonDissection.LeafLengthMoment
open LeafRawPlacement LeafProjectedArea LeafVDAngleBalance

theorem grid_of_sqrt_three (K : Subfield ℝ) (hs : Real.sqrt 3 ∈ K) : GridField K := by
  have two : (2:ℝ) ∈ K := by convert K.add_mem K.one_mem K.one_mem using 1 <;> norm_num
  have unit : (1:ℝ) ∈ angleUnits K := by
    rw [unit_mem_iff]; simp only [one_mul]
    change Real.cos (Real.pi/6) ∈ K ∧ Real.sin (Real.pi/6) ∈ K
    rw [Real.cos_pi_div_six,Real.sin_pi_div_six]
    exact ⟨K.div_mem hs two,K.div_mem K.one_mem two⟩
  have mem (k : ℤ) : (k:ℝ) ∈ angleUnits K := by simpa using (angleUnits K).zsmul_mem unit k
  exact ⟨fun k => ((unit_mem_iff K _).mp (mem k)).1, fun k => ((unit_mem_iff K _).mp (mem k)).2⟩

end PolygonDissection.LeafLengthMoment
