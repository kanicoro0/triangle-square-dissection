import PolygonDissection.LeafVertexProjection

/-! Positive collinear length addition for arbitrary indexed runs.
The same statement handles an accepted inner run, any of its stop
intervals, and an outer side. No distinctness or angle phase is needed
beyond the positive forward displacement relation. -/
namespace PolygonDissection.LeafLengthAdditivity
open scoped BigOperators
open ProblemStatement
noncomputable section

def length (a b : Plane) : ℝ := Real.sqrt (sqDist a b)

theorem length_symm (a b : Plane) : length a b = length b a := by
  unfold length sqDist
  congr 1
  ring

theorem length_scaled (a b c d : Plane) (k : ℝ) (hk : 0 ≤ k)
    (hx : d.1-c.1 = k*(b.1-a.1))
    (hy : d.2-c.2 = k*(b.2-a.2)) :
    length c d = k*length a b := by
  have hs : sqDist c d = k^2*sqDist a b := by
    unfold sqDist
    calc
      _ = (d.1-c.1)^2+(d.2-c.2)^2 := by ring
      _ = _ := by rw [hx,hy]; ring
  have hnon : 0 ≤ sqDist a b := by unfold sqDist; positivity
  unfold length
  rw [hs,Real.sqrt_mul (sq_nonneg k),Real.sqrt_sq hk]

theorem length_add (a b c : Plane) (k : ℝ) (hk : 0 < k)
    (hx : c.1-b.1 = k*(b.1-a.1))
    (hy : c.2-b.2 = k*(b.2-a.2)) :
    length a c = length a b + length b c := by
  have hbc := length_scaled a b b c k hk.le hx hy
  have hcx : c.1-a.1 = (1+k)*(b.1-a.1) := by linarith only [hx]
  have hcy : c.2-a.2 = (1+k)*(b.2-a.2) := by linarith only [hy]
  rw [length_scaled a b a c (1+k) (by linarith) hcx hcy,hbc]
  ring

/-- A run of n+1 positively aligned segments. The hypotheses concern
only adjacent displacements. Keep the ratio to the last segment in
the induction invariant so any initial subrun can be extended. -/
theorem run_length (p : ℕ → Plane) (n : ℕ)
    (hforward : ∀ i < n, ∃ k : ℝ, 0 < k ∧
      (p (i+2)).1-(p (i+1)).1 = k*((p (i+1)).1-(p i).1) ∧
      (p (i+2)).2-(p (i+1)).2 = k*((p (i+1)).2-(p i).2)) :
    (∃ c : ℝ, 0 < c ∧
      (p (n+1)).1-(p 0).1 = c*((p (n+1)).1-(p n).1) ∧
      (p (n+1)).2-(p 0).2 = c*((p (n+1)).2-(p n).2)) ∧
    length (p 0) (p (n+1)) =
      ∑ i ∈ Finset.range (n+1), length (p i) (p (i+1)) := by
  induction n with
  | zero =>
    exact ⟨⟨1,zero_lt_one,by ring,by ring⟩,by simp⟩
  | succ n ih =>
    obtain ⟨⟨c,hc,hcx,hcy⟩,hl⟩ :=
      ih (fun i hi => hforward i (by omega))
    obtain ⟨k,hk,hx,hy⟩ := hforward n (by omega)
    have hsumx : (p (n+2)).1-(p 0).1 =
        (1+c/k)*((p (n+2)).1-(p (n+1)).1) := by
      calc
        _ = ((p (n+2)).1-(p (n+1)).1)+((p (n+1)).1-(p 0).1) := by ring
        _ = _ := by
          rw [hcx,hx]
          field_simp [ne_of_gt hk] <;> ring
    have hsumy : (p (n+2)).2-(p 0).2 =
        (1+c/k)*((p (n+2)).2-(p (n+1)).2) := by
      calc
        _ = ((p (n+2)).2-(p (n+1)).2)+((p (n+1)).2-(p 0).2) := by ring
        _ = _ := by
          rw [hcy,hy]
          field_simp [ne_of_gt hk] <;> ring
    refine ⟨⟨1+c/k,by linarith [div_pos hc hk],hsumx,hsumy⟩,?_⟩
    have Hx : (p (n+2)).1-(p (n+1)).1 =
        (k/c)*((p (n+1)).1-(p 0).1) := by
      rw [hcx,hx]
      field_simp [ne_of_gt hc] <;> ring
    have Hy : (p (n+2)).2-(p (n+1)).2 =
        (k/c)*((p (n+1)).2-(p 0).2) := by
      rw [hcy,hy]
      field_simp [ne_of_gt hc] <;> ring
    rw [length_add (p 0) (p (n+1)) (p (n+2)) (k/c) (div_pos hk hc) Hx Hy,
      hl]
    simpa only [Nat.succ_eq_add_one, Nat.add_assoc] using
      (Finset.sum_range_succ (fun i => length (p i) (p (i+1))) (n+1)).symm

/-- Each stop interval has the same length as the sum of its basic
segments. Re-indexing uses only the actual saved order. -/
theorem subrun_length (p : ℕ → Plane) (a n : ℕ)
    (hforward : ∀ i < n, ∃ k : ℝ, 0 < k ∧
      (p (a+i+2)).1-(p (a+i+1)).1 = k*((p (a+i+1)).1-(p (a+i)).1) ∧
      (p (a+i+2)).2-(p (a+i+1)).2 = k*((p (a+i+1)).2-(p (a+i)).2)) :
    length (p a) (p (a+n+1)) =
      ∑ i ∈ Finset.range (n+1), length (p (a+i)) (p (a+i+1)) := by
  have h := (run_length (fun i => p (a+i)) n (by
    intro i hi
    simpa [Nat.add_assoc] using hforward i hi)).2
  simpa [Nat.add_assoc] using h

end
end PolygonDissection.LeafLengthAdditivity
