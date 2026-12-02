import Mathlib.Tactic

/-! Angle inventory at square sites. Angles are in units of π/6.
A 60 degree angle scores +1, every other rational angle −1. -/
namespace PolygonDissection.SquareSixtyBudget

noncomputable section
open Classical

def rationalAngle (x : ℝ) : Prop := ∃ q : ℚ, x=(q:ℝ)
def score (x : ℝ) : ℤ := by classical exact if x=2 then 1 else if rationalAngle x then -1 else 0

private theorem rational_complement {x y : ℝ} (s : rationalAngle (x+y))
    (hx : x=2) : rationalAngle y := by
  obtain ⟨q,hq⟩ := s
  exact ⟨q-2,by push_cast; linarith⟩

theorem pair {x y : ℝ} (s : rationalAngle (x+y)) (ne : x+y≠4) :
    score x + score y ≤ 0 := by
  classical
  by_cases h : x=2
  · have hy : y≠2 := by intro e; apply ne; linarith
    simp [score,h,hy,rational_complement s h]
  by_cases h' : y=2
  · rw [add_comm] at s
    simp [score,h,h',rational_complement s h']
  simp only [score,if_neg h,if_neg h']
  split_ifs <;> decide

theorem triple {x y z : ℝ} (s : rationalAngle (x+y+z)) (h : ¬ (x=2 ∧ y=2 ∧ z=2)) :
    score x + score y + score z ≤ 1 := by
  classical
  obtain ⟨q,hq⟩ := s
  have rat (u : ℝ) (e : u=(q:ℝ)-4) : rationalAngle u := ⟨q-4,by push_cast; exact e⟩
  have xy : x=2 → y=2 → rationalAngle z := fun a b => rat z (by linarith)
  have yz : y=2 → z=2 → rationalAngle x := fun a b => rat x (by linarith)
  have xz : x=2 → z=2 → rationalAngle y := fun a b => rat y (by linarith)
  unfold score
  split_ifs <;> first | decide | tauto

/-- Summing the site bounds. c,s,t count square corners or side points
with the stated number of internal ports; q is the number of interior
triple sites, f of which have a flat sector. -/
theorem global_bound (c₀ c₁ c₂ s₁ s₂ q f d h r : ℤ)
    (corners : c₀+c₁+c₂=4) (ports : c₁+2*c₂+s₁+2*s₂+q=4)
    (sites : 2*h-r ≤ -c₀+c₂+s₂+q-f+2*d) :
    2*h+s₁+s₂+f ≤ r+2*d := by omega

/-- The geometric inputs are stated separately: three apex angles, two
irrational angles per owner, no opposite square corners in one piece, and
a bend between the two trivalent sites of a two-junction kernel. -/
theorem twelve_forces_common_site (N h r s f d q bends ports : ℕ)
    (small : N≤12) (irr : r+6≤N) (apices : 3≤h)
    (budget : 2*h+s+f≤r+2*d) (triples : 3*d≤h) (side : d≤s)
    (excess : ports+q=4) (contacts : ports≤2+2*s)
    (qbound : q≤2) (count : N+f=8+s+2*q+2*bends)
    (lens : q=2 → 1≤bends) : d=1 ∧ h=3 := by omega

/-- Each triple-60 site must use a distinct non-apex 60 degree angle.
This removes the exceptional sites even with unboundedly many corners. -/
theorem marked_budget (N h r s f d q bends : ℕ)
    (marks : 3+d≤h) (budget : 2*h+s+f≤r+2*d)
    (irr : r+6≤N) (count : N+f=8+s+2*q+2*bends) :
    6+s+f+2*(h-(3+d))≤r ∧ 2+f≤q+bends := by omega

theorem square_bend (q f bends : ℕ) (qbound : q≤2)
    (lens : q=2 → 1≤bends) (marked : 2+f≤q+bends) : 1≤bends := by omega

end
end PolygonDissection.SquareSixtyBudget

#print axioms PolygonDissection.SquareSixtyBudget.pair
#print axioms PolygonDissection.SquareSixtyBudget.triple
#print axioms PolygonDissection.SquareSixtyBudget.global_bound
#print axioms PolygonDissection.SquareSixtyBudget.twelve_forces_common_site

#print axioms PolygonDissection.SquareSixtyBudget.marked_budget
#print axioms PolygonDissection.SquareSixtyBudget.square_bend
