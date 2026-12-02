import PolygonDissection.SharedFrameSector

namespace PolygonDissection.SharedFrameSector
open Kind

def cc (c : Kind) : ℤ := if Conv c then 1 else -1

def complement12 : Kind → Kind
  | convex => reflex | reflex => convex | two => ten | ten => two
  | three => nine | nine => three | four => eight | eight => four

def complement6 : Kind → Kind
  | two => four | three => three | four => two | _ => convex

private theorem normalize_sub (k x z : ℝ) : k-x=z ↔ x=k-z := by
  constructor <;> intro h <;> linarith

theorem supplement (x : ℝ) (lo : 0<x) (hi : x<6) : kind (6-x) = complement6 (kind x) := by
  have lt : 6-x<6 := by linarith
  have n8 : x≠8 := by linarith
  have n9 : x≠9 := by linarith
  have n10 : x≠10 := by linarith
  have nm2 : x≠ -2 := by linarith
  have nm3 : x≠ -3 := by linarith
  have nm4 : x≠ -4 := by linarith
  unfold kind
  simp only [normalize_sub]
  norm_num [n8,n9,n10,nm2,nm3,nm4,hi,lt]
  by_cases a : x=2 <;> by_cases b : x=3 <;> by_cases c : x=4 <;> simp_all [complement6]

theorem full_complement (x : ℝ) (flat : x≠6) : kind (12-x) = complement12 (kind x) := by
  by_cases h : x=2 ∨ x=3 ∨ x=4 ∨ x=8 ∨ x=9 ∨ x=10
  · rcases h with h|h|h|h|h|h <;> subst x <;> norm_num [kind,complement12]
  · push_neg at h
    obtain ⟨h2,h3,h4,h8,h9,h10⟩ := h
    unfold kind
    simp only [normalize_sub]
    by_cases s : x<6
    · have t : ¬12-x<6 := by linarith
      norm_num [s,t,h2,h3,h4,h8,h9,h10,complement12]
    · have t : 12-x<6 := by rcases lt_or_gt_of_ne flat with lt|gt <;> linarith
      norm_num [s,t,h2,h3,h4,h8,h9,h10,complement12]

theorem ordinary_cancel (x y : ℝ) (sum : x+y=12) (flat : x≠6) (m : Marks) :
    cc (kind x) + cc (kind y) = 0 ∧ B (kind x) m + B (kind y) m = 0 ∧
    D (kind x) m + D (kind y) m = 0 := by
  have allKinds : ∀ (c : Kind) (j : Marks),
      cc c + cc (complement12 c) = 0 ∧ B c j + B (complement12 c) j = 0 ∧
      D c j + D (complement12 c) j = 0 := by decide +kernel
  rw [show y=12-x by linarith,full_complement x flat]
  exact allKinds _ _

theorem half_pair (x y : ℝ) (sum : x+y=6) (hx : 0<x) (hy : 0<y) (m : Marks) :
    cc (kind x) + cc (kind y) = 2 ∧
    0 ≤ B (kind x) m + B (kind y) m ∧ B (kind x) m + B (kind y) m ≤ 2 ∧
    D (kind x) m + D (kind y) m = -2*(B (kind x) m + B (kind y) m) := by
  have h : x<6 := by linarith
  have cv : Conv (kind x) := by
    unfold kind
    split_ifs <;> norm_num [Conv,high,low] <;> linarith
  have allKinds : ∀ (c : Kind) (j : Marks), Conv c →
      cc c + cc (complement6 c) = 2 ∧ 0 ≤ B c j + B (complement6 c) j ∧
      B c j + B (complement6 c) j ≤ 2 ∧
      D c j + D (complement6 c) j = -2*(B c j + B (complement6 c) j) := by decide +kernel
  rw [show y=6-x by linarith,supplement x hx h]
  exact allKinds _ _ cv

end PolygonDissection.SharedFrameSector
#print axioms PolygonDissection.SharedFrameSector.ordinary_cancel
#print axioms PolygonDissection.SharedFrameSector.half_pair
