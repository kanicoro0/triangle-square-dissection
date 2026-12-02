import PolygonDissection.LeafAreaScaleObstruction

/-! One real parameter for each motion and one slope for each exceptional
incidence suffice. Both charts include the missing-axis case. -/
namespace PolygonDissection.LeafProjectedArea

open Set ProblemStatement LeafRawPlacement LeafRigidOrientation CellOwnerWitness
open LeafRigidCorners CommonEdgeOwners LeafRawTargetProfile CellKernelIntervals CellBoundaryChain
noncomputable section

/-- Stereographic coordinate of the first orthogonal column. The omitted
point (-1,0) already has rational coordinates; either determinant is allowed. -/
def motionParameter (f : RigidMotion) : ℝ := (colX f).2 / (1 + (colX f).1)

theorem matrixOver_of_parameter (K : Subfield ℝ) (f : RigidMotion)
    (hh : motionParameter f ∈ K) : MatrixOver K f := by
  let x := (colX f).1
  let y := (colX f).2
  let z := (colY f).1
  let v := (colY f).2
  let k := motionParameter f
  have unit : x^2+y^2=1 := (orthonormal f).1
  have perp : x*z+y*v=0 := (orthonormal f).2.2
  have hxy : x ∈ K ∧ y ∈ K := by
    by_cases he : 1+x = 0
    · have hx : x = -1 := by linarith
      have hy : y = 0 := by rw [hx] at unit; nlinarith
      exact ⟨hx ▸ K.neg_mem K.one_mem,hy ▸ K.zero_mem⟩
    · have rel : k*(1+x)=y := div_mul_cancel₀ _ he
      have re : k^2*(1+x)=1-x := by
        apply mul_right_cancel₀ he
        calc
          _ = (k*(1+x))^2 := by ring
          _ = (1-x)*(1+x) := by rw [rel]; linarith only [unit]
      have den : 1+k^2 ≠ 0 := by positivity
      have hx : x = (1-k^2)/(1+k^2) := (eq_div_iff den).mpr (by linarith only [re])
      have hxK : x ∈ K := hx ▸ K.div_mem (K.sub_mem K.one_mem (K.pow_mem hh 2))
        (K.add_mem K.one_mem (K.pow_mem hh 2))
      exact ⟨hxK,rel ▸ K.mul_mem hh (K.add_mem K.one_mem hxK)⟩
  let e := orientation f
  have det : x*v-y*z=e := rfl
  have heK : e ∈ K := by
    rcases orientation_cases f with h|h
    · exact (show e=1 from h) ▸ K.one_mem
    · exact (show e= -1 from h) ▸ K.neg_mem K.one_mem
  have hz : z = -e*y := by
    calc
      z = (x^2+y^2)*z := by rw [unit,one_mul]
      _ = x*(x*z+y*v)-y*(x*v-y*z) := by ring
      _ = -e*y := by rw [perp,det]; ring
  have hv : v = e*x := by
    calc
      v = (x^2+y^2)*v := by rw [unit,one_mul]
      _ = y*(x*z+y*v)+x*(x*v-y*z) := by ring
      _ = e*x := by rw [perp,det]; ring
  change x ∈ K ∧ z ∈ K ∧ y ∈ K ∧ v ∈ K
  exact ⟨hxy.1,hz ▸ K.mul_mem (K.neg_mem heK) hxy.2,hxy.2,hv ▸ K.mul_mem heK hxy.1⟩

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)

def dartSlope (d : Occurrence w.n w.s) : ℝ :=
  ((w.data.finish d).2-(w.data.start d).2) / ((w.data.finish d).1-(w.data.start d).1)

theorem direction_of_slope (K : Subfield ℝ) (d : Occurrence w.n w.s)
    (h : dartSlope w d ∈ K) : DartDirection w K d := by
  let x := (w.data.finish d).1-(w.data.start d).1
  let y := (w.data.finish d).2-(w.data.start d).2
  by_cases h0 : x = 0
  · exact ⟨(0,1),y,by simpa using h0,by simp [y]⟩
  · refine ⟨(1,⟨_,h⟩),x,by simp [x],?_⟩
    exact (div_mul_cancel₀ y h0).symm

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.matrixOver_of_parameter
#print axioms PolygonDissection.LeafProjectedArea.direction_of_slope
