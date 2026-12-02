import PolygonDissection.ExteriorSideMetric

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement TargetCornerOwnership TargetTriangleSides LeafRawTargetProfile LeafLengthAdditivity
open ExteriorChordWinding
open scoped BigOperators
noncomputable section
set_option maxRecDepth 12000
open private chord_reverse from PolygonDissection.ExteriorLeafRead
open private phase_sum from PolygonDissection.ExteriorChordWinding

theorem phase_reverse {p q : Plane} (ne : p≠q) {r : ℚ} (h : chordArg q p=phase r) :
    chordArg p q=phase (r+1:ℚ) := by
  rw [chord_reverse q p ne.symm,h]
  push_cast
  rw [phase_sum]
  simp [phase]

def linearTips (w : Word) : Prop := ∀ i : Fin (letters w).length, i.val+1<(letters w).length →
  let a := (sideNumbers w)[i.val]!
  let b := (sideNumbers w)[(cyclicNext i).val]!
  a≤b ∧ (((letters w).get (cyclicNext i)).1=true → a<b)

theorem triangle_linear_tips (i : Fin triangleWords.size) : linearTips triangleWords[i] := by
  have all : ∀ j : Fin triangleWords.size, linearTips triangleWords[j] := by unfold linearTips; decide +kernel
  exact all i

theorem constant_on_row {n : Nat} {J : Type*} (row : Fin n → Nat) (tip : Fin n → Bool) (j : Fin n → J)
    (inc : ∀ i : Fin n, i.val+1<n → row i≤row (cyclicNext i) ∧ (tip (cyclicNext i)=true → row i<row (cyclicNext i)))
    (stay : ∀ i, tip (cyclicNext i)=false → j (cyclicNext i)=j i)
    (a b : Fin n) (same : row a=row b) : j a=j b := by
  cases n with
  | zero => exact Fin.elim0 a
  | succ n =>
    have next (i : Fin n) : cyclicNext i.castSucc=i.succ := by
      apply Fin.ext; exact Nat.mod_eq_of_lt i.succ.isLt
    have le (i : Fin n) : row i.castSucc≤row i.succ := by simpa only [next] using (inc i.castSucc i.succ.isLt).1
    have mono : Monotone row := Fin.monotone_iff_le_succ.mpr le
    have cons (i : Fin n) (h : row i.castSucc=row i.succ) : j i.succ=j i.castSucc := by
      have h' := (inc i.castSucc i.succ.isLt).2
      rw [next] at h'
      have no : tip i.succ=false := Bool.eq_false_iff.mpr fun c => (ne_of_lt (h' c) h)
      have yes := stay i.castSucc (by rwa [next])
      rwa [next] at yes
    have withinPrefix (x : Fin (n+1)) : ∀ y≤x, row y=row x → j y=j x := by
      induction x using Fin.induction with
      | zero =>
        intro y bound _
        obtain rfl : y=0 := le_antisymm bound (Fin.zero_le _)
        rfl
      | succ z ih =>
        intro y bound eq
        rcases lt_or_eq_of_le bound with lt|rfl
        · have prev : y≤z.castSucc := by change y.val≤z.val; exact Nat.le_of_lt_succ lt
          have h := le_antisymm (le z) (eq ▸ mono prev)
          exact (ih y prev (eq.trans h.symm)).trans (cons z h).symm
        · rfl
    rcases le_total a b with h|h
    · exact withinPrefix b a h same
    · exact (withinPrefix a b h same.symm).symm

namespace TriangleSide
def reverseOffset (i : Fin 3) : ℚ := ![1,-(1/3),1/3] i

theorem phase_of_run {p q : Plane} {i : Fin 3} (h : runs unitAreaSide i p q) :
    chordArg p q=phase ((reverseOffset i+1:ℚ):ℝ) := by
  have ne : p≠q := fun e => (ne_of_lt h.2.2) (congrArg (coord unitAreaSide i) e)
  apply phase_reverse ne
  have raw := TargetExteriorAngles.triangle_step_phase _ q p ((runs_iff ..).mp ⟨i,h⟩)
  rcases raw with ⟨a,ha⟩|⟨a,ha⟩|⟨a,ha⟩
  all_goals change chordArg q p=_ at ha
  all_goals fin_cases i <;> simp [runs,line,coord,reverseOffset] at h ⊢
  all_goals first
    | rw [ha]; unfold phase; apply congrArg ((↑) : ℝ → Real.Angle); norm_num <;> ring_nf <;> done
    | exfalso; linarith [a.2.2,h.2.2]
    | exfalso; simp only [leftSlack,rightSlack] at a h; have z : 0<Real.sqrt 3 := by positivity
      have hz := mul_pos z (sub_pos.mpr a.2.2); linarith [h.1,h.2.1,a.1,a.2.1]

end TriangleSide

namespace SquareSide
theorem rational_phase {p q : Plane} {i : Fin 4} (h : runs i p q) : ∃ z : ℚ, chordArg p q=phase z := by
  have raw : TargetSideSupport.CWStep q p := by
    fin_cases i <;> simp [runs] at h
    · exact Or.inr (Or.inr (Or.inl ⟨h.2.1,h.1,h.2.2⟩))
    · exact Or.inr (Or.inl ⟨h.2.1,h.1,h.2.2⟩)
    · exact Or.inr (Or.inr (Or.inr ⟨h.2.1,h.1,h.2.2⟩))
    · exact Or.inl ⟨h.2.1,h.1,h.2.2⟩
  have ne : p≠q := by rintro rfl; fin_cases i <;> simp [runs] at h
  rcases TargetExteriorAngles.square_step_phase q p raw with ⟨_,k⟩|⟨_,k⟩|⟨_,k⟩|⟨_,k⟩
  all_goals change chordArg q p=_ at k
  · exact ⟨(1/2:ℚ)+1,phase_reverse ne (by rw [k]; unfold phase; apply congrArg ((↑) : ℝ → Real.Angle); norm_num <;> ring)⟩
  · exact ⟨-(1/2:ℚ)+1,phase_reverse ne (by rw [k]; unfold phase; apply congrArg ((↑) : ℝ → Real.Angle); norm_num <;> ring)⟩
  · exact ⟨(1:ℚ)+1,phase_reverse ne (by rw [k]; unfold phase; apply congrArg ((↑) : ℝ → Real.Angle); norm_num <;> ring)⟩
  · exact ⟨(0:ℚ)+1,phase_reverse ne (by rw [k]; unfold phase; norm_num)⟩
end SquareSide
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.TriangleSide.phase_of_run
#print axioms PolygonDissection.ExteriorPortWords.SquareSide.rational_phase
