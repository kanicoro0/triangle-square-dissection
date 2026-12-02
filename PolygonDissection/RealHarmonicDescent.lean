import PolygonDissection.RealNormalScale
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.Complex.Polynomial.Basic

/-! From a single cosine of a multiple of an angle, both original
coordinates are in the real normal hull. The same integer multiple
works for the sine after quadrupling. -/
namespace PolygonDissection.RealHarmonicDescent
open Polynomial Polynomial.Chebyshev RealNormalScale
open scoped Polynomial
noncomputable section

theorem cos_mem (K : Subfield ℝ) (n : ℤ) (ne : n≠0) (x : ℝ)
    (mem : Real.cos (n*x)∈K) : Real.cos x∈hull K := by
  let c : K := ⟨Real.cos (n*x),mem⟩
  let p : K[X] := T K n - Polynomial.C c
  have eval (y : ℝ) : aeval (Real.cos y) p = Real.cos (n*y) - (c:ℝ) := by
    rw [show p=T K n - Polynomial.C c from rfl,map_sub,aeval_T,T_real_cos,Polynomial.aeval_C]
    rfl
  have nz : p≠0 := by
    intro z
    have fst := eval 0
    have snd := eval (Real.pi/n)
    rw [z,map_zero,mul_zero,Real.cos_zero] at fst
    rw [z,map_zero,show (n:ℝ)*(Real.pi/n)=Real.pi by field_simp [show (n:ℝ)≠0 by exact_mod_cast ne],
      Real.cos_pi] at snd
    linarith
  apply of_split_root K p _ nz (by rw [eval]; exact sub_self _)
  let j := Complex.ofRealHom
  let i := algebraMap K ℝ
  apply splits_of_comp i j (IsAlgClosed.splits_codomain p)
  intro a ha
  obtain ⟨y,rfl⟩ := Complex.cos_surjective a
  have eq := (Polynomial.mem_roots ((Polynomial.map_ne_zero_iff (j.comp i).injective).mpr nz)).mp ha
  change ((p.map (j.comp i)).eval (Complex.cos y))=0 at eq
  simp only [p,Polynomial.map_sub,map_T,Polynomial.map_C,eval_sub,T_complex_cos,eval_C,sub_eq_zero] at eq
  change Complex.cos (n*y)=(Real.cos (n*x):ℂ) at eq
  rw [Complex.ofReal_cos] at eq
  obtain ⟨k,plus|minus⟩ := Complex.cos_eq_cos_iff.mp eq
  all_goals
    have im := congrArg Complex.im (by first | exact plus | exact minus)
    simp [Complex.mul_im] at im
    have hy : y.im=0 := by
      rcases (by first | exact mul_eq_zero.mp im.symm | exact mul_eq_zero.mp im | simpa using im :
        (n:ℝ)=0 ∨ y.im=0) with h|h
      · exact (ne (by exact_mod_cast h)).elim
      · exact h
    have yr : (y.re:ℂ)=y := Complex.ext rfl (by simpa using hy.symm)
    exact ⟨Real.cos y.re,by change (Real.cos y.re:ℂ)=_; rw [Complex.ofReal_cos,yr]⟩

theorem harmonic_in_base (K : Subfield ℝ) (k : ℤ) (x : ℝ)
    (mem : Real.cos x∈K) : (T ℝ k).eval (Real.cos x)∈K := by
  let c : K := ⟨_,mem⟩
  have he : (algebraMap K ℝ) ((T K k).eval c)=(T ℝ k).eval (c:ℝ) := by
      rw [← eval₂_at_apply,eval₂_eq_eval_map,map_T]; rfl
  exact he ▸ ((T K k).eval c).property

theorem coordinates (K : Subfield ℝ) (n : ℤ) (ne : n≠0) (x : ℝ)
    (mem : Real.cos (n*x)∈K) : Real.cos x∈hull K ∧ Real.sin x∈hull K := by
  refine ⟨cos_mem K n ne x mem,?_⟩
  have four : Real.cos ((4*n:ℤ)*(Real.pi/2-x))∈K := by
    have trig : ((4*n:ℤ):ℝ)*(Real.pi/2-x)=n*(2*Real.pi)-(4:ℤ)*((n:ℝ)*x) := by push_cast; ring
    rw [trig,Real.cos_int_mul_two_pi_sub,← T_real_cos (n*x) 4]
    exact harmonic_in_base K 4 (n*x) mem
  have h := cos_mem K (4*n) (mul_ne_zero (by decide) ne) (Real.pi/2-x) four
  rwa [Real.cos_pi_div_two_sub] at h

/-- Each corner may have a different rational rotation and multiplier.
Clear the rotation with twice its denominator in the base field. -/
theorem shifted (K : Subfield ℝ) (n : ℤ) (ne : n≠0) (q : ℚ) (x : ℝ)
    (mem : Real.cos (n*x+q*Real.pi)∈K) : Real.cos x∈hull K ∧ Real.sin x∈hull K := by
  let m : ℤ := 2*(q.den:ℤ)
  have pos : (0:ℤ)<q.den := by exact_mod_cast q.pos
  have mn : m*n≠0 := mul_ne_zero (by dsimp [m]; omega) ne
  apply coordinates K (m*n) mn x
  have base := harmonic_in_base K m _ mem
  rw [T_real_cos] at base
  have den : (q.den:ℝ)≠0 := by exact_mod_cast q.den_nz
  have prod : (q.den:ℝ)*(q:ℝ)=q.num := by rw [Rat.cast_def]; field_simp
  have eq : (m:ℝ)*(n*x+(q:ℝ)*Real.pi)=((m*n:ℤ):ℝ)*x+(q.num:ℝ)*(2*Real.pi) := by
    dsimp [m]; push_cast; linear_combination 2*Real.pi*prod
  rwa [eq,Real.cos_add_int_mul_two_pi] at base

end
end PolygonDissection.RealHarmonicDescent
#print axioms PolygonDissection.RealHarmonicDescent.coordinates
