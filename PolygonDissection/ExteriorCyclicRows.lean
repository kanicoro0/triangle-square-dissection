import PolygonDissection.ExteriorDiskLeaves
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords
open scoped BigOperators
set_option maxRecDepth 12000
noncomputable section
open private nextEquiv nextEquiv_apply from PolygonDissection.ExteriorWordNaming

/-- A side may be subdivided arbitrarily. A scalar distance from its
initial corner telescopes around the full cyclic word. At a terminal
corner the coordinate resets to zero and contributes the full side length. -/
theorem cyclic_row_total {n : Nat} (row : Fin n → Nat) (corner : Fin n → Bool)
    (dist u : Fin n → ℝ) (a : ℝ) (r : Nat)
    (reset : ∀ i, corner i=true → u i=0)
    (stay : ∀ i, corner (cyclicNext i)=false → row (cyclicNext i)=row i)
    (edge : ∀ i, dist i=(if corner (cyclicNext i) then a else 0)+u (cyclicNext i)-u i)
    (one : ∃! i, row i=r ∧ corner (cyclicNext i)=true) :
    (∑ i, if row i=r then dist i else 0)=a := by
  obtain ⟨last,hit,unique⟩ := one
  let pot (i : Fin n) := if row i=r then u i else 0
  have eq (i : Fin n) : (if row i=r then dist i else 0)=
      (if i=last then a else 0)+pot (cyclicNext i)-pot i := by
    by_cases c : corner (cyclicNext i)=true
    · have z := reset _ c
      by_cases rr : row i=r
      · have h := unique i ⟨rr,c⟩
        subst last; simp [edge,c,z,pot,rr]
      · have h : i≠last := fun e => rr (e ▸ hit.1)
        simp [h,pot,z,rr]
    · have no := Bool.eq_false_iff.mpr c
      have h : i≠last := fun e => c (e ▸ hit.2)
      by_cases rr : row i=r <;> simp [edge,no,pot,stay i no,h,rr]
  have perm : (∑ i, pot (cyclicNext i))=∑ i, pot i := by
    simpa only [nextEquiv_apply] using Equiv.sum_comp (nextEquiv n) pot
  simp_rw [eq]
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,perm,add_sub_cancel_right]
  simp

/-- Everything in these three tests is literal word data. They check
side changes only at the next tip and a unique terminal tip per row. -/
def rowSyntax (sides : Nat) (w : Word) : Prop :=
  (∀ i : Fin (letters w).length, (sideNumbers w)[i.val]! < sides) ∧
  (∀ i : Fin (letters w).length, ((letters w).get (cyclicNext i)).1=false →
    (sideNumbers w)[(cyclicNext i).val]! =(sideNumbers w)[i.val]!) ∧
  ∀ r : Fin sides, ∃! i : Fin (letters w).length,
    (sideNumbers w)[i.val]! =r.val ∧ ((letters w).get (cyclicNext i)).1=true

instance (sides : Nat) (w : Word) : Decidable (rowSyntax sides w) := by
  unfold rowSyntax ExistsUnique; infer_instance

theorem triangle_row_syntax (i : Fin triangleWords.size) : rowSyntax 3 triangleWords[i] := by
  have all : ∀ i : Fin triangleWords.size, rowSyntax 3 triangleWords[i] := by decide +kernel
  exact all i

theorem square_row_syntax (i : Fin squareWords.size) : rowSyntax 4 squareWords[i] := by
  have all : ∀ i : Fin squareWords.size, rowSyntax 4 squareWords[i] := by decide +kernel
  exact all i
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.cyclic_row_total
#print axioms PolygonDissection.ExteriorPortWords.square_row_syntax
