import PolygonDissection.ExteriorChordWinding
import PolygonDissection.ExteriorMixedCharts
import PolygonDissection.LeafCommonHandedness

namespace PolygonDissection.ExteriorChordWinding
open ProblemStatement LeafRigidOrientation LeafAntipodalRays ExteriorBlockPhase
open scoped ComplexConjugate Classical
noncomputable section

def chordArg (p q : Plane) : Real.Angle := (complexVector (q-p)).arg

private theorem nonzero (v : Plane) (h : v ≠ 0) : complexVector v ≠ 0 := by
  intro eq
  exact h (Prod.ext (congrArg Complex.re eq) (congrArg Complex.im eq))

theorem rigid_chord (f : RigidMotion) {p q : Plane} (ne : p≠q) :
    chordArg (f.toEquiv p) (f.toEquiv q) =
      ExteriorChordWinding.phase (columnAngle f) +
      signed (decide (orientation f ≠ 1)) (chordArg p q) := by
  let v := q-p
  have nv := nonzero v (sub_ne_zero.mpr ne.symm)
  have nc : complexVector (colX f) ≠ 0 := by
    apply nonzero
    intro eq
    have h := (orthonormal f).1
    simp [eq] at h
  have hd : linearPart f v=f.toEquiv q-f.toEquiv p := by simpa [v] using linear_delta f p q 1
  have he := effective_complex f v
  have raw : complexVector (linearPart f v) = complexVector (colX f)*
      (if orientation f = 1 then complexVector v else conj (complexVector v)) := by
    by_cases h : orientation f=1
    · simpa [effective,LeafAntipodalRays.phase,h] using he
    · rw [effective,if_neg h] at he
      change complexVector (-linearPart f v) = _ at he
      simpa [LeafAntipodalRays.phase,h,show complexVector (-linearPart f v) = -complexVector (linearPart f v) from rfl] using he
  change ((complexVector (f.toEquiv q-f.toEquiv p)).arg : Real.Angle) = _
  rw [← hd,raw]
  have col : ExteriorChordWinding.phase (columnAngle f) = ((complexVector (colX f)).arg : Real.Angle) := by
    simp [ExteriorChordWinding.phase,columnAngle,complexVector,Real.pi_ne_zero]
  rw [col]
  by_cases h : orientation f=1 <;> simp [h,signed,Complex.arg_mul_coe_angle nc nv,
    Complex.arg_mul_coe_angle nc (show conj (complexVector v) ≠ 0 by simpa using nv),
    Complex.arg_conj_coe_angle,chordArg,v]

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.rigid_chord
