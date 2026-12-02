import PolygonDissection.ExteriorTriangleStep
import PolygonDissection.ExteriorCyclicRows
import PolygonDissection.LeafLengthAdditivity

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement TargetCornerOwnership TargetTriangleSides LeafRawTargetProfile LeafLengthAdditivity
open scoped Classical BigOperators
noncomputable section

namespace TriangleSide
theorem coord_bounds {p : Plane} (mem : p∈triangle unitAreaSide) {i : Fin 3} (onLine : line unitAreaSide i p=0) :
    0≤coord unitAreaSide i p ∧ coord unitAreaSide i p≤unitAreaSide := by
  obtain ⟨y,l,r⟩ := (mem_iff_slacks _ unit_side_pos _).mp mem
  have g : 0<Real.sqrt 3 := by positivity
  unfold leftSlack at l; unfold rightSlack at r
  fin_cases i <;> simp [line,coord,leftSlack,rightSlack] at onLine ⊢ <;> constructor <;>
    apply (mul_le_mul_left g).mp <;> linarith

theorem coord_corner {p : Plane} {i : Fin 3} (h : p∈triangleCorners) (onLine : line unitAreaSide i p=0) :
    coord unitAreaSide i p=0 ∨ coord unitAreaSide i p=unitAreaSide := by
  obtain ⟨j,rfl⟩ := (mem_triangleCorners p).mp h
  have pos := unit_side_pos
  have hp : 0<Real.sqrt 3*unitAreaSide := by positivity
  fin_cases i <;> fin_cases j <;>
    norm_num [line,coord,corner,leftSlack,rightSlack] at onLine ⊢ <;> first | left; linarith | right; linarith | exfalso; nlinarith

theorem distance {a : ℝ} {p q : Plane} {i : Fin 3} (step : runs a i p q) :
    length p q=coord a i q-coord a i p := by
  have pos := sub_pos.mpr step.2.2
  apply (Real.sqrt_eq_iff_eq_sq (show 0≤sqDist p q by unfold sqDist; positivity) pos.le).mpr
  obtain ⟨hp,hq,_⟩ := step
  have sq := Real.sq_sqrt (by norm_num : (0:ℝ)≤3)
  fin_cases i <;> simp [line,coord,rightSlack,leftSlack] at hp hq ⊢ <;> unfold sqDist
  · rw [hp,hq]; ring
  · rw [show p.2=Real.sqrt 3*(a-p.1) by linarith,show q.2=Real.sqrt 3*(a-q.1) by linarith]
    ring_nf; rw [sq]; ring
  · rw [show p.2=Real.sqrt 3*p.1 by linarith,show q.2=Real.sqrt 3*q.1 by linarith]
    ring_nf; rw [sq]; ring
end TriangleSide

namespace SquareSide
def coord (i : Fin 4) (p : Plane) : ℝ := ![p.1,p.2,1-p.1,1-p.2] i

theorem coord_bounds {p : Plane} (h : p∈square 1) (i : Fin 4) : 0≤coord i p ∧ coord i p≤1 := by
  obtain ⟨l,r,b,t⟩ := h
  fin_cases i <;> simp [coord] <;> constructor <;> linarith

theorem coord_corner {p : Plane} (h : p∈squareCorners) (i : Fin 4) : coord i p=0 ∨ coord i p=1 := by
  obtain ⟨hx,hy⟩ := (mem_squareCorners p).mp h
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> fin_cases i <;> norm_num [coord,hx,hy]

theorem distance {p q : Plane} {i : Fin 4} (step : runs i p q) : length p q=coord i q-coord i p := by
  fin_cases i <;> simp [runs] at step <;> obtain ⟨hp,hq,lt⟩ := step <;>
    simp [length,sqDist,coord,hp,hq,Real.sqrt_sq_eq_abs] <;>
    first | rw [abs_of_neg (sub_neg.mpr lt)]; ring | rw [abs_of_pos (sub_pos.mpr lt)]; ring | linarith
end SquareSide

/-- Shared readout for both outside cycles. Local charts may be numbered
in any rotation. The finite row labels only need their literal tip grammar. -/
theorem chart_rows {n sides : Nat} {J : Type*} (row : Fin n → Nat) (tip : Fin n → Bool)
    (p : Fin n → Plane) (j : Fin n → J) (u : J → Plane → ℝ) (a : ℝ)
    (bound : ∀ i, 0≤u (j i) (p i) ∧ u (j i) (p (cyclicNext i))≤a)
    (edge : ∀ i, length (p i) (p (cyclicNext i))=u (j i) (p (cyclicNext i))-u (j i) (p i))
    (positive : ∀ i, u (j i) (p i)<u (j i) (p (cyclicNext i)))
    (cornerA : ∀ i, tip i=true → u (j i) (p i)=0 ∨ u (j i) (p i)=a)
    (cornerB : ∀ i, tip (cyclicNext i)=true → u (j i) (p (cyclicNext i))=0 ∨ u (j i) (p (cyclicNext i))=a)
    (same : ∀ i, tip (cyclicNext i)=false → j (cyclicNext i)=j i)
    (stay : ∀ i, tip (cyclicNext i)=false → row (cyclicNext i)=row i)
    (last : ∀ r : Fin sides, ∃! i, row i=r.val ∧ tip (cyclicNext i)=true) (r : Fin sides) :
    (∑ i, if row i=r.val then length (p i) (p (cyclicNext i)) else 0)=a := by
  let pot (i : Fin n) := u (j i) (p i)
  have reset (i) (h : tip i=true) : pot i=0 :=
    (cornerA i h).resolve_right (ne_of_lt ((positive i).trans_le (bound i).2))
  apply cyclic_row_total _ _ _ pot a r reset stay _ (last r)
  intro i
  rw [edge]
  cases h : tip (cyclicNext i) with
  | false => simp [pot,h,same i h]
  | true =>
    have end' := (cornerB i h).resolve_left (ne_of_gt ((bound i).1.trans_lt (positive i)))
    simp [h,end',reset _ h,pot]
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.chart_rows
