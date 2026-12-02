import PolygonDissection.ExteriorPassChord
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement LeafAntipodalRays ExteriorBlockPhase
open private phase_sum from PolygonDissection.ExteriorChordWinding
open private chord_reverse from PolygonDissection.ExteriorLeafRead
open scoped Classical
noncomputable section

def RationalApart (a b : Real.Angle) := ∃ q : ℚ, a=b+phase q

theorem RationalApart.refl (a : Real.Angle) : RationalApart a a := ⟨0,by simp [phase]⟩

theorem RationalApart.trans {a b c : Real.Angle} (h : RationalApart a b) (g : RationalApart b c) :
    RationalApart a c := by
  obtain ⟨q,rfl⟩ := h
  obtain ⟨r,rfl⟩ := g
  exact ⟨r+q,by push_cast; rw [phase_sum,add_assoc]⟩

theorem RationalApart.symm {a b : Real.Angle} (h : RationalApart a b) : RationalApart b a := by
  obtain ⟨q,rfl⟩ := h
  exact ⟨-q,by simp [phase,neg_mul,Real.Angle.coe_neg]⟩

theorem RationalApart.chart (c : Charts) (d : Bool) {a b : Real.Angle} (h : RationalApart a b) :
    RationalApart (chartAngle c d a) (chartAngle c d b) := by
  obtain ⟨q,rfl⟩ := h
  refine ⟨if d && c.flip then -q else q,?_⟩
  cases d <;> cases h : c.flip <;> simp [chartAngle,signed,h,phase,Real.Angle.coe_neg] <;> abel

/-- Directed parallel nonzero chords differ by a rational half-turn even
when their real scalar is negative. -/
theorem parallel_phase {a b c d : Plane} (ne : a≠b) (k : ℝ) (nz : k≠0)
    (x : d.1-c.1=k*(b.1-a.1)) (y : d.2-c.2=k*(b.2-a.2)) :
    RationalApart (chordArg c d) (chordArg a b) := by
  have pos {a b c d : Plane} {l : ℝ} (hl : 0<l)
      (hx : d.1-c.1=l*(b.1-a.1)) (hy : d.2-c.2=l*(b.2-a.2)) : chordArg c d=chordArg a b := by
    have eq : complexVector (d-c)=(l:ℂ)*complexVector (b-a) := by
      apply Complex.ext
      · simpa [complexVector,Complex.mul_re] using hx
      · simpa [complexVector,Complex.mul_im] using hy
    simp only [chordArg,eq,Complex.arg_real_mul _ hl]
  rcases lt_or_gt_of_ne nz with neg|positive
  · have eq := pos (a:=b) (b:=a) (c:=c) (d:=d) (neg_pos.mpr neg)
      (by rw [x]; ring) (by rw [y]; ring)
    refine ⟨1,?_⟩
    rw [eq,chord_reverse _ _ ne]; simp [phase]
  · rw [pos positive x y]
    exact RationalApart.refl _

/-- Choose one lift for each used group and one rational offset per
(actual direction, group). Equal directed chords in a triangular row
therefore receive literally equal rational offsets. -/
theorem group_lifts {A : Type*} (group : A → Nat) (angle : A → Real.Angle)
    (relative : ∀ i j, group i=group j → RationalApart (angle i) (angle j)) :
    ∃ (base : Nat → ℝ) (offset : A → ℚ),
      (∀ i, angle i=phase (base (group i)+offset i)) ∧
      ∀ i j, group i=group j → angle i=angle j → offset i=offset j := by
  let ref (g : Nat) : Real.Angle := if h : ∃ i, group i=g then angle h.choose else 0
  let base (g : Nat) : ℝ := (ref g).toReal/Real.pi
  have lifted (g) : phase (base g)=ref g := by simp [base,phase,Real.pi_ne_zero]
  let off (g : Nat) (a : Real.Angle) : ℚ := if h : RationalApart a (ref g) then h.choose else 0
  refine ⟨base,fun i => off (group i) (angle i),?_,fun _ _ hg ha => congrArg₂ off hg ha⟩
  intro i
  have used : ∃ j, group j=group i := ⟨i,rfl⟩
  have rel : RationalApart (angle i) (ref (group i)) := by
    simpa only [ref,dif_pos used] using relative i used.choose used.choose_spec.symm
  rw [phase_sum,lifted]
  simpa only [off,dif_pos rel] using rel.choose_spec
end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.parallel_phase
#print axioms PolygonDissection.ExteriorChordWinding.group_lifts
