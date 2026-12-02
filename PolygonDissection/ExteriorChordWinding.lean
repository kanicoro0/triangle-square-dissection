import PolygonDissection.ExteriorAlternatingPath
import PolygonDissection.ExteriorPathPhases
import PolygonDissection.DirectedAngle

namespace PolygonDissection.ExteriorChordWinding
open ExteriorAlternatingPath ExteriorBlockPhase

noncomputable def phase (x : ℝ) : Real.Angle := ↑(x*Real.pi)
noncomputable def signed (s : Bool) (x : Real.Angle) := if s then -x else x

theorem phase_winding {u v : ℝ} (eq : phase u = phase v) :
    ∃ k : ℤ, u=v+2*(k:ℝ) := by
  obtain ⟨k,hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.mp eq
  refine ⟨k,?_⟩
  apply (mul_right_cancel₀ Real.pi_ne_zero)
  linarith only [hk,show (v+2*(k:ℝ))*Real.pi=v*Real.pi+2*Real.pi*k by ring]

private theorem phase_sum (a b : ℝ) : phase (a+b)=phase a+phase b := by
  simp [phase,add_mul,Real.Angle.coe_add]

private theorem phase_sign (s : Bool) (a : ℝ) : phase (Signed s a)=signed s (phase a) := by
  cases s <;> simp [phase,Signed,signed,Real.Angle.coe_neg]

/-- The key is the directed endpoint bit in its placement's orientation
convention. Equal keys on the ends of an odd path give a negative sign.
The exponent and sign are transported together on the given path. -/
theorem along {X : Type*} {C I : X → X} (key : X → Bool)
    (angle : X → Real.Angle) (δ : ℝ)
    (congr : ∀ d, ∃ n : ℤ, angle (C d) =
      signed (key d == key (C d)) (angle d) + phase ((n:ℝ)*δ))
    (overlap : ∀ d, I d ≠ d → angle (I d)=angle d ∧ key (I d)= !key d)
    {a b} (path : Odd C I a b) :
    ∃ n : ℤ, angle b=signed (key a == key b) (angle a)+phase ((n:ℝ)*δ) := by
  induction path with
  | first => exact congr _
  | @extend b _ distinct ih =>
    obtain ⟨n,hn⟩ := ih
    obtain ⟨r,hr⟩ := congr (I b)
    obtain ⟨same,toggle⟩ := overlap b distinct
    rw [same,toggle,hn] at hr
    refine ⟨(if (!key b == key (C (I b))) then -n else n)+r,?_⟩
    cases ha : key a <;> cases hb : key b <;> cases hc : key (C (I b)) <;>
      simp [ha,hb,hc,signed,add_mul,phase_sum,phase,Real.Angle.coe_add,
        Real.Angle.coe_neg] at hr ⊢ <;> rw [hr] <;> abel

/-- Lift the equation on the circle once, at the terminal actual slot.
A reversed terminal chord adds one half-turn before lifting. -/
theorem lifted {X : Type*} {C I : X → X} (key : X → Bool)
    (angle : X → Real.Angle) (δ u v : ℝ) (rev : Bool)
    (congr : ∀ d, ∃ n : ℤ, angle (C d) =
      signed (key d == key (C d)) (angle d)+phase ((n:ℝ)*δ))
    (overlap : ∀ d, I d ≠ d → angle (I d)=angle d ∧ key (I d)= !key d)
    {a b} (path : Odd C I a b) (src : angle a=phase u)
    (dst : angle b=phase (v+(if rev then 1 else 0))) :
    ∃ n k : ℤ, v+(if rev then 1 else 0)=Signed (key a == key b) u+(n:ℝ)*δ+2*(k:ℝ) := by
  obtain ⟨n,h⟩ := along key angle δ congr overlap path
  rw [src,dst,← phase_sign,← phase_sum] at h
  exact ⟨n,phase_winding h⟩

end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.lifted
