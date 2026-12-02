import PolygonDissection.Independent

/-! Soundness of the linear-length fragment under a checked input renaming.
This includes arbitrary proposed leaf pairings and feasibility, but does not
claim preservation of the full component, circuit, or direction SMT predicate. -/

set_option warningAsError true
namespace PolygonDissection.ModelSemantics
open ModelCertificate

theorem check_length_signature (s t : Model) (r : Renaming)
    (h : check s t r = true) (i : Nat) (hi : i < s.leaves.length) :
    sorted (((s.leaves.getD i default).lengths).map (lookup r.lengthVars)) =
      sorted (t.leaves.getD (lookup r.leaves i) default).lengths := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, List.mem_range, beq_iff_eq] at h
  aesop

/-- The value of an entire maximal leaf, including all elementary intervals. -/
def leafValue (m : Model) (x : Nat → ℝ) (i : Nat) : ℝ :=
  ((m.leaves.getD i default).lengths.map x).sum

def rowValue (m : Model) (x : Nat → ℝ) (i : Nat) : ℝ :=
  ((m.rows.getD i []).map (leafValue m x)).sum

def pullback (r : Renaming) (x : Nat → ℝ) : Nat → ℝ :=
  fun i => x (lookup r.lengthVars i)

theorem leafValue_transport (s t : Model) (r : Renaming)
    (h : check s t r = true) (x : Nat → ℝ) (i : Nat) (hi : i < s.leaves.length) :
    leafValue s (pullback r x) i = leafValue t x (lookup r.leaves i) := by
  exact Independent.renamed_length_sum_sound _ _ _ x (check_length_signature s t r h i hi)

theorem check_row_signature (s t : Model) (r : Renaming)
    (h : check s t r = true) (i : Nat) (hi : i < s.rows.length) :
    sorted ((s.rows.getD i []).map (lookup r.leaves)) =
      sorted (t.rows.getD (lookup r.rows i) []) := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, List.mem_range, beq_iff_eq] at h
  aesop

/-- Bounds are an explicit precondition here; no well-formedness is inferred
from a successful isomorphism check alone. -/
def RowsValid (m : Model) : Prop :=
  ∀ row ∈ m.rows, ∀ i ∈ row, i < m.leaves.length

theorem rowValue_transport (s t : Model) (r : Renaming)
    (h : check s t r = true) (valid : RowsValid s) (x : Nat → ℝ)
    (i : Nat) (hi : i < s.rows.length) :
    rowValue s (pullback r x) i = rowValue t x (lookup r.rows i) := by
  unfold rowValue
  trans ((s.rows.getD i []).map (fun j => leafValue t x (lookup r.leaves j))).sum
  · congr 1
    apply List.map_congr_left
    intro j hj
    apply leafValue_transport s t r h x j
    apply valid (s.rows.getD i []) ?_ j hj
    rw [List.getD_eq_getElem s.rows [] hi]
    exact List.getElem_mem hi
  · exact Independent.renamed_length_sum_sound _ _ _ (leafValue t x)
      (check_row_signature s t r h i hi)

theorem check_join_transport (s t : Model) (r : Renaming)
    (h : check s t r = true) (i : Nat) (hi : i < s.join.length) :
    lookup t.join (token r i) = token r (lookup s.join i) := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, List.mem_range, beq_iff_eq] at h
  aesop

theorem lookup_bound (p : List Nat) (n : Nat) (hp : p.Perm (List.range n))
    (i : Nat) (hi : i < n) : lookup p i < n := by
  have hl : p.length = n := by simpa using hp.length_eq
  have hi' : i < p.length := by omega
  have hm : p[i] ∈ p := List.getElem_mem hi'
  have hm' : p[i] ∈ List.range n := hp.mem_iff.mp hm
  simpa only [lookup, List.getD_eq_getElem p 0 hi', List.mem_range] using hm'

theorem permutation_forall (p : List Nat) (n : Nat) (hp : p.Perm (List.range n))
    (P : Nat → Prop) :
    (∀ i, i < n → P (lookup p i)) ↔ (∀ j, j < n → P j) := by
  constructor
  · intro h j hj
    have hjp : j ∈ p := hp.mem_iff.mpr (List.mem_range.mpr hj)
    obtain ⟨i, hi, hval⟩ := List.mem_iff_getElem.mp hjp
    have hl : p.length = n := by simpa using hp.length_eq
    have hi' : i < n := by omega
    have he : lookup p i = j := by simpa only [lookup, List.getD_eq_getElem p 0 hi] using hval
    rw [← he]
    exact h i hi'
  · intro h i hi
    exact h _ (lookup_bound p n hp i hi)

theorem check_row_permutation (s t : Model) (r : Renaming) (h : check s t r = true) :
    r.rows.Perm (List.range s.rows.length) := by
  apply permutation_sound
  simp only [check, Bool.and_eq_true] at h
  aesop

theorem check_variable_permutation (s t : Model) (r : Renaming) (h : check s t r = true) :
    r.lengthVars.Perm (List.range s.lengthVars) := by
  apply permutation_sound
  simp only [check, Bool.and_eq_true] at h
  aesop

theorem check_row_sizes (s t : Model) (r : Renaming) (h : check s t r = true) :
    s.rows.length = t.rows.length := by
  simp only [check, Bool.and_eq_true, beq_iff_eq] at h
  aesop

theorem check_variable_sizes (s t : Model) (r : Renaming) (h : check s t r = true) :
    s.lengthVars = t.lengthVars := by
  simp only [check, Bool.and_eq_true, beq_iff_eq] at h
  aesop

theorem check_row_rhs (s t : Model) (r : Renaming) (h : check s t r = true)
    (a : ℝ) (i : Nat) (hi : i < s.rows.length) :
    (if i < 3 then a else 1) = (if lookup r.rows i < 3 then a else 1) := by
  have ht : decide (i<3) = decide (lookup r.rows i<3) := by
    simp only [check, Bool.and_eq_true, List.all_eq_true, List.mem_range, beq_iff_eq] at h
    aesop
  simp only [decide_eq_decide] at ht
  by_cases h₁ : i<3
  · simp only [if_pos h₁, if_pos (ht.mp h₁)]
  · simp only [if_neg h₁, if_neg (mt ht.mpr h₁)]

def Positive (m : Model) (x : Nat → ℝ) : Prop :=
  ∀ i, i < m.lengthVars → 0 < x i

def RowEquations (m : Model) (a : ℝ) (x : Nat → ℝ) : Prop :=
  ∀ i, i < m.rows.length → rowValue m x i = (if i<3 then a else 1)

theorem positive_iff (s t : Model) (r : Renaming) (h : check s t r = true) (x : Nat → ℝ) :
    Positive s (pullback r x) ↔ Positive t x := by
  unfold Positive pullback
  rw [permutation_forall r.lengthVars s.lengthVars (check_variable_permutation s t r h) (fun j => 0 < x j)]
  rw [check_variable_sizes s t r h]

theorem row_equations_iff (s t : Model) (r : Renaming) (h : check s t r = true)
    (valid : RowsValid s) (a : ℝ) (x : Nat → ℝ) :
    RowEquations s a (pullback r x) ↔ RowEquations t a x := by
  unfold RowEquations
  calc
    _ ↔ ∀ i, i < s.rows.length → rowValue t x (lookup r.rows i) =
        (if lookup r.rows i<3 then a else 1) := by
      apply forall_congr'
      intro i
      apply imp_congr_right
      intro hi
      rw [rowValue_transport s t r h valid x i hi, check_row_rhs s t r h a i hi]
    _ ↔ ∀ j, j < s.rows.length → rowValue t x j = (if j<3 then a else 1) :=
      permutation_forall r.rows s.rows.length (check_row_permutation s t r h)
        (fun j => rowValue t x j = (if j<3 then a else 1))
    _ ↔ _ := by rw [check_row_sizes s t r h]

theorem matched_lengths_iff (s t : Model) (r : Renaming) (h : check s t r = true)
    (x : Nat → ℝ) (i j : Nat) (hi : i < s.leaves.length) (hj : j < s.leaves.length) :
    (leafValue s (pullback r x) i = leafValue s (pullback r x) j) ↔
      (leafValue t x (lookup r.leaves i) = leafValue t x (lookup r.leaves j)) := by
  rw [leafValue_transport s t r h x i hi, leafValue_transport s t r h x j hj]

def LengthsValid (m : Model) : Prop :=
  ∀ e ∈ m.leaves, ∀ i ∈ e.lengths, i < m.lengthVars

def validData (m : Model) : Bool :=
  m.rows.all (fun row => row.all (fun i => decide (i < m.leaves.length))) &&
  m.leaves.all (fun e => e.lengths.all (fun i => decide (i < m.lengthVars)))

theorem validData_sound (m : Model) (h : validData m = true) : RowsValid m ∧ LengthsValid m := by
  simpa only [validData, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq,
    RowsValid, LengthsValid] using h

def PairIndicesValid (m : Model) (pairs : List (Nat × Nat)) : Prop :=
  ∀ ij ∈ pairs, ij.1 < m.leaves.length ∧ ij.2 < m.leaves.length

def renamePairs (r : Renaming) (pairs : List (Nat × Nat)) : List (Nat × Nat) :=
  pairs.map (fun ij => (lookup r.leaves ij.1, lookup r.leaves ij.2))

def MatchedEquations (m : Model) (x : Nat → ℝ) (pairs : List (Nat × Nat)) : Prop :=
  ∀ ij ∈ pairs, leafValue m x ij.1 = leafValue m x ij.2

theorem matched_equations_iff (s t : Model) (r : Renaming) (h : check s t r = true)
    (pairs : List (Nat × Nat)) (valid : PairIndicesValid s pairs) (x : Nat → ℝ) :
    MatchedEquations s (pullback r x) pairs ↔ MatchedEquations t x (renamePairs r pairs) := by
  constructor
  · intro hs ij hij
    obtain ⟨ab, hab, rfl⟩ := List.mem_map.mp hij
    exact (matched_lengths_iff s t r h x ab.1 ab.2 (valid ab hab).1 (valid ab hab).2).mp (hs ab hab)
  · intro ht ij hij
    apply (matched_lengths_iff s t r h x ij.1 ij.2 (valid ij hij).1 (valid ij hij).2).mpr
    exact ht _ (List.mem_map.mpr ⟨ij, hij, rfl⟩)

def LinearConstraints (m : Model) (a : ℝ) (x : Nat → ℝ) (pairs : List (Nat × Nat)) : Prop :=
  Positive m x ∧ RowEquations m a x ∧ MatchedEquations m x pairs

theorem linear_constraints_iff (s t : Model) (r : Renaming) (h : check s t r = true)
    (rows : RowsValid s) (pairs : List (Nat × Nat)) (valid : PairIndicesValid s pairs)
    (a : ℝ) (x : Nat → ℝ) :
    LinearConstraints s a (pullback r x) pairs ↔ LinearConstraints t a x (renamePairs r pairs) := by
  exact and_congr (positive_iff s t r h x)
    (and_congr (row_equations_iff s t r h rows a x) (matched_equations_iff s t r h pairs valid x))

theorem leafValue_congr (m : Model) (valid : LengthsValid m) (x y : Nat → ℝ)
    (he : ∀ k, k < m.lengthVars → x k = y k) (i : Nat) (hi : i < m.leaves.length) :
    leafValue m x i = leafValue m y i := by
  unfold leafValue
  congr 1
  apply List.map_congr_left
  intro k hk
  apply he
  apply valid (m.leaves.getD i default) ?_ k hk
  rw [List.getD_eq_getElem m.leaves default hi]
  exact List.getElem_mem hi

theorem rowValue_congr (m : Model) (rows : RowsValid m) (lengths : LengthsValid m)
    (x y : Nat → ℝ) (he : ∀ k, k < m.lengthVars → x k = y k)
    (i : Nat) (hi : i < m.rows.length) : rowValue m x i = rowValue m y i := by
  unfold rowValue
  congr 1
  apply List.map_congr_left
  intro k hk
  apply leafValue_congr m lengths x y he k
  apply rows (m.rows.getD i []) ?_ k hk
  rw [List.getD_eq_getElem m.rows [] hi]
  exact List.getElem_mem hi

theorem linear_constraints_congr (m : Model) (rows : RowsValid m) (lengths : LengthsValid m)
    (pairs : List (Nat × Nat)) (valid : PairIndicesValid m pairs) (a : ℝ) (x y : Nat → ℝ)
    (he : ∀ k, k < m.lengthVars → x k = y k) :
    LinearConstraints m a x pairs ↔ LinearConstraints m a y pairs := by
  unfold LinearConstraints Positive RowEquations MatchedEquations
  apply and_congr
  · apply forall_congr'
    intro i
    apply imp_congr_right
    intro hi
    rw [he i hi]
  · apply and_congr
    · apply forall_congr'
      intro i
      apply imp_congr_right
      intro hi
      rw [rowValue_congr m rows lengths x y he i hi]
    · apply forall_congr'
      intro ij
      apply imp_congr_right
      intro hij
      rw [leafValue_congr m lengths x y he ij.1 (valid ij hij).1,
          leafValue_congr m lengths x y he ij.2 (valid ij hij).2]

theorem pullback_exists (p : List Nat) (n : Nat) (hp : p.Perm (List.range n)) (x : Nat → ℝ) :
    ∃ y : Nat → ℝ, ∀ i, i < n → y (lookup p i) = x i := by
  classical
  have hl : p.length = n := by simpa using hp.length_eq
  have hn : p.Nodup := hp.nodup_iff.mpr (List.nodup_range)
  let f : Fin n → Nat := fun i => lookup p i
  have hf : Function.Injective f := by
    intro i j he
    apply Fin.ext
    have hi : i.val < p.length := by omega
    have hj : j.val < p.length := by omega
    have he' : p[i.val] = p[j.val] := by
      simpa only [f, lookup, List.getD_eq_getElem p 0 hi, List.getD_eq_getElem p 0 hj] using he
    exact hn.getElem_inj_iff.mp he'
  refine ⟨Function.extend f (fun i => x i) (fun _ => 0), ?_⟩
  intro i hi
  exact hf.extend_apply (fun j => x j) (fun _ => 0) ⟨i,hi⟩

/-- A checked model renaming preserves feasibility of the entire exact linear
length system, for every proposed leaf pairing and every real target side. -/
theorem linear_feasibility_iff (s t : Model) (r : Renaming) (h : check s t r = true)
    (rows : RowsValid s) (lengths : LengthsValid s)
    (pairs : List (Nat × Nat)) (valid : PairIndicesValid s pairs) (a : ℝ) :
    (∃ x, LinearConstraints s a x pairs) ↔
      (∃ y, LinearConstraints t a y (renamePairs r pairs)) := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨y, hy⟩ := pullback_exists r.lengthVars s.lengthVars (check_variable_permutation s t r h) x
    refine ⟨y, (linear_constraints_iff s t r h rows pairs valid a y).mp ?_⟩
    apply (linear_constraints_congr s rows lengths pairs valid a x (pullback r y) ?_).mp hx
    intro k hk
    exact (hy k hk).symm
  · rintro ⟨y, hy⟩
    exact ⟨pullback r y, (linear_constraints_iff s t r h rows pairs valid a y).mpr hy⟩

end PolygonDissection.ModelSemantics
