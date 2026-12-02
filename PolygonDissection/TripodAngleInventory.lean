import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic

/-! Angle inventory for the triangle tripod and the square with one
flat central sector. Units are π/6. Each entry in a pair list names one
of its two sectors; the other is determined by the local angle sum. -/
namespace PolygonDissection.TripodAngleInventory
noncomputable section

def pairs (k : ℝ) (xs : List ℝ) : List ℝ := xs.flatMap fun x => [x,k-x]

def tally (f : ℝ → ℤ) (xs : List ℝ) := (xs.map f).sum

theorem tally_append (f : ℝ → ℤ) (xs ys : List ℝ) :
    tally f (xs ++ ys) = tally f xs + tally f ys := by simp [tally]

theorem tally_pairs (f h : ℝ → ℤ) (k : ℝ) (xs : List ℝ)
    (ok : ∀ x ∈ xs, f x + f (k-x) = h x) : tally f (pairs k xs) = tally h xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have tail := ih (fun a ha => ok a (List.mem_cons_of_mem x ha))
    change f x + (f (k-x) + tally f (pairs k xs)) = h x + tally h xs
    rw [← add_assoc,ok x (by simp),tail]

def sign60 (x : ℝ) : ℤ :=
  if x=2 ∨ x=8 then 1 else if x=4 ∨ x=10 then -1 else 0

theorem cancel60 (k x : ℝ) (hk : k=6 ∨ k=12) (hx : 0<x ∧ x<k) :
    sign60 x + sign60 (k-x) = 0 := by
  have refl (z : ℝ) : k-x=z ↔ x=k-z := by constructor <;> intro e <;> linarith
  unfold sign60
  simp only [refl]
  rcases hk with rfl | rfl
  · have a : x ≠ 8 := by linarith [hx.2]
    have b : x ≠ 10 := by linarith [hx.2]
    have c : x ≠ -2 := by linarith [hx.1]
    have d : x ≠ -4 := by linarith [hx.1]
    norm_num [a,b,c,d]
    by_cases h : x=2 <;> by_cases j : x=4 <;> simp_all
  · norm_num
    by_cases a : x=2 <;> by_cases b : x=4 <;> by_cases c : x=8 <;>
      by_cases d : x=10 <;> simp_all

def Valid (k : ℝ) (xs : List ℝ) := ∀ x ∈ xs, 0 < x ∧ x < k

private theorem zero60 (k : ℝ) (hk : k=6 ∨ k=12) (xs : List ℝ) (hv : Valid k xs) :
    tally sign60 (pairs k xs) = 0 := by
  rw [tally_pairs sign60 (fun _ => 0) k xs (fun x hx => cancel60 k x hk (hv x hx))]
  simp [tally]

/-- The free lists at budget 12 may have any finite length. -/
structure Profile where
  a : ℝ
  b : ℝ
  c : ℝ
  centerSum : a+b+c=12
  tport : List ℝ
  sport : List ℝ
  treg : List ℝ
  sreg : List ℝ
  tport_ok : Valid 6 tport
  sport_ok : Valid 6 sport
  treg_ok : Valid 12 treg
  sreg_ok : Valid 12 sreg
  tsize : tport.length = 3
  ssize : sport.length = 4
  matching : ([2,2,2,a,b,c] ++ pairs 6 tport ++ pairs 12 treg).Perm
    ([3,3,3,3] ++ pairs 6 sport ++ pairs 12 sreg)

private theorem balance (d : Profile) (f : ℝ → ℤ) :
    tally f [2,2,2,d.a,d.b,d.c] + tally f (pairs 6 d.tport) + tally f (pairs 12 d.treg) =
    tally f [3,3,3,3] + tally f (pairs 6 d.sport) + tally f (pairs 12 d.sreg) := by
  simpa only [tally,List.map_append,List.sum_append] using (d.matching.map f).sum_eq

theorem center (d : Profile) : d.a = 4 ∧ d.b = 4 ∧ d.c = 4 := by
  have eq := balance d sign60
  rw [zero60 6 (.inl rfl) _ d.tport_ok,zero60 6 (.inl rfl) _ d.sport_ok,
      zero60 12 (.inr rfl) _ d.treg_ok,zero60 12 (.inr rfl) _ d.sreg_ok] at eq
  have lo (x : ℝ) : -1 ≤ sign60 x := by unfold sign60; split_ifs <;> decide
  have values (x : ℝ) (hx : sign60 x = -1) : x=4 ∨ x=10 := by
    unfold sign60 at hx
    split_ifs at hx with hp hn <;> first | exact hn | contradiction
  have two : sign60 2 = 1 := by norm_num [sign60]
  have three : sign60 3 = 0 := by norm_num [sign60]
  simp [tally,two,three] at eq
  obtain ha | ha := values d.a (by linarith [lo d.b,lo d.c,lo d.a])
  all_goals obtain hb | hb := values d.b (by linarith [lo d.b,lo d.c,lo d.a])
  all_goals obtain hc | hc := values d.c (by linarith [lo d.b,lo d.c,lo d.a])
  all_goals first | exact ⟨ha,hb,hc⟩ | exfalso; linarith [d.centerSum]

def acute (x : ℝ) := min x (6-x)

def indicator (r x : ℝ) : ℤ := if x = r then 1 else 0

def signedMark (r x : ℝ) : ℤ :=
  if x < 6 then indicator r (acute x)
  else if 6 < x then -indicator r (acute (12-x)) else 0

private theorem cancelReg (r x : ℝ) : signedMark r x + signedMark r (12-x) = 0 := by
  have sub : 12-(12-x) = x := by ring
  unfold signedMark
  split_ifs <;> simp_all <;> linarith

private theorem pairedPort (r x : ℝ) (h : 0<x ∧ x<6) :
    signedMark r x + signedMark r (6-x) = 2 * indicator r (acute x) := by
  have hb : 6-x < 6 := by linarith
  have ha : acute (6-x) = acute x := by simp [acute,min_comm]
  rw [signedMark,if_pos h.2,signedMark,if_pos hb,ha,two_mul]

private theorem tally_double (f : ℝ → ℤ) (xs : List ℝ) :
    tally (fun x => 2*f x) xs = 2*tally f xs := by
  induction xs with
  | nil => simp [tally]
  | cons x xs ih => change 2 * f x + tally (fun y => 2*f y) xs = 2 * (f x + tally f xs); rw [mul_add,ih]

theorem port_inventory (d : Profile) (r : ℝ) :
    tally (fun x => indicator r (acute x)) d.tport + 3 * indicator r 2 =
    tally (fun x => indicator r (acute x)) d.sport + 2 * indicator r 3 := by
  obtain ⟨ha,hb,hc⟩ := center d
  have eq := balance d (signedMark r)
  have reg (xs : List ℝ) : tally (signedMark r) (pairs 12 xs) = 0 := by
    rw [tally_pairs _ (fun _ => 0) _ xs (fun x _ => cancelReg r x)]
    simp [tally]
  have port (xs : List ℝ) (hv : Valid 6 xs) : tally (signedMark r) (pairs 6 xs) =
      2 * tally (fun x => indicator r (acute x)) xs := by
    rw [tally_pairs _ (fun x => 2*indicator r (acute x)) _ xs (fun x hx => pairedPort r x (hv x hx)),tally_double]
  rw [ha,hb,hc,reg,reg,port _ d.tport_ok,port _ d.sport_ok] at eq
  norm_num [tally,signedMark,acute] at eq ⊢
  omega

end
end PolygonDissection.TripodAngleInventory
#print axioms PolygonDissection.TripodAngleInventory.center
#print axioms PolygonDissection.TripodAngleInventory.port_inventory
