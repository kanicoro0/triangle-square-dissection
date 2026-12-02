import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-! Local bounds for the two orbit-marked angles. Convex and reflex
ordinary classes keep the strict cut at a straight angle. Membership
in a frame orbit may vary separately for every true sector. -/
namespace PolygonDissection.SharedFrameSector

inductive Kind | convex | two | three | four | reflex | eight | nine | ten
  deriving DecidableEq, Fintype, Repr
open Kind

noncomputable def kind (x : ℝ) : Kind := by
  classical
  exact if x=2 then two else if x=3 then three else if x=4 then four else
    if x=8 then eight else if x=9 then nine else if x=10 then ten else
    if x<6 then convex else reflex

def low : Kind → ℤ
  | convex => 0 | reflex => 6 | two => 2 | three => 3 | four => 4
  | eight => 8 | nine => 9 | ten => 10

def high : Kind → ℤ
  | convex => 6 | reflex => 12 | c => low c

def Fits (c : Kind) (x : ℝ) : Prop :=
  (low c : ℝ) ≤ x ∧ x ≤ (high c : ℝ) ∧
    (low c < high c → (low c : ℝ) < x ∧ x < (high c : ℝ))

theorem fits_kind (x : ℝ) (lo : 0<x) (hi : x<12) (hf : x≠6) : Fits (kind x) x := by
  unfold kind
  split_ifs <;> simp_all [Fits,low,high] <;> repeat' constructor <;> first | linarith | exact lt_of_le_of_ne ‹6 ≤ x› (Ne.symm hf)

def g : Kind → ℤ | two | eight => 1 | four | ten => -1 | _ => 0
def h : Kind → ℤ | three => 1 | nine => -1 | _ => 0

structure Marks where
  tri : Bool
  square : Bool
  deriving DecidableEq, Fintype

def B (c : Kind) (m : Marks) : ℤ := if m.square then h c else 0
def D (c : Kind) (m : Marks) : ℤ := (if m.tri then g c else 0) - 2*B c m

def neg90 : Kind → ℤ | nine => -1 | _ => 0
def pos90 : Kind → ℤ | three => 1 | _ => 0
def minD : Kind → ℤ | three => -2 | four | ten => -1 | _ => 0
def maxD : Kind → ℤ | nine => 2 | two | eight => 1 | _ => 0

theorem bounds : ∀ (c : Kind) (m : Marks),
    neg90 c ≤ B c m ∧ B c m ≤ pos90 c ∧ minD c ≤ D c m ∧ D c m ≤ maxD c := by
  decide +kernel

def Feasible (n : ℤ) (a b c : Kind) : Prop :=
  low a+low b+low c ≤ n ∧ n ≤ high a+high b+high c ∧
  (low a<high a ∨ low b<high b ∨ low c<high c →
    low a+low b+low c < n ∧ n < high a+high b+high c)

instance (n : ℤ) (a b c : Kind) : Decidable (Feasible n a b c) := by
  unfold Feasible; infer_instance

theorem feasible_of_sum {x y z : ℝ} {a b c : Kind} {n : ℤ}
    (ha : Fits a x) (hb : Fits b y) (hc : Fits c z) (sum : x+y+z=n) :
    Feasible n a b c := by
  obtain ⟨al,au,astrict⟩ := ha
  obtain ⟨bl,bu,bstrict⟩ := hb
  obtain ⟨cl,cu,cstrict⟩ := hc
  refine ⟨?_,?_,?_⟩
  · exact_mod_cast (show (low a:ℝ)+low b+low c ≤ n by linarith)
  · exact_mod_cast (show (n:ℝ) ≤ high a+high b+high c by linarith)
  · rintro (o|o|o)
    · obtain ⟨sl,su⟩ := astrict o
      exact ⟨by exact_mod_cast (show (low a:ℝ)+low b+low c < n by linarith),
        by exact_mod_cast (show (n:ℝ) < high a+high b+high c by linarith)⟩
    · obtain ⟨sl,su⟩ := bstrict o
      exact ⟨by exact_mod_cast (show (low a:ℝ)+low b+low c < n by linarith),
        by exact_mod_cast (show (n:ℝ) < high a+high b+high c by linarith)⟩
    · obtain ⟨sl,su⟩ := cstrict o
      exact ⟨by exact_mod_cast (show (low a:ℝ)+low b+low c < n by linarith),
        by exact_mod_cast (show (n:ℝ) < high a+high b+high c by linarith)⟩

def Conv (c : Kind) := high c ≤ 6
instance (c : Kind) : Decidable (Conv c) := by unfold Conv; infer_instance

/-- Each decision is on three eight-valued angular categories. -/
theorem convex_triple : ∀ a b c, Conv a → Conv b → Conv c → Feasible 12 a b c →
    pos90 a+pos90 b+pos90 c ≤ 1 ∧ -3 ≤ minD a+minD b+minD c ∧
    0 ≤ neg90 a+neg90 b+neg90 c ∧ maxD a+maxD b+maxD c ≤ 1 := by decide +kernel

theorem reflex_triple : ∀ a b c, Conv a → Conv b → ¬ Conv c → Feasible 12 a b c →
    pos90 a+pos90 b+pos90 c ≤ 1 ∧ -2 ≤ minD a+minD b+minD c ∧
    -1 ≤ neg90 a+neg90 b+neg90 c ∧ maxD a+maxD b+maxD c ≤ 3 := by decide +kernel

theorem outer_triple : ∀ a b c, Conv a → Conv b → Conv c → Feasible 6 a b c →
    pos90 a+pos90 b+pos90 c ≤ 1 ∧ -2 ≤ minD a+minD b+minD c := by decide +kernel

theorem outer_middle : ∀ a b c (l m r : Marks), Conv a → Conv b → Conv c →
    l.tri = false → r.tri = false →
    0 ≤ B a l+B b m+B c r ∧ D a l+D b m+D c r ≤ 1 := by
  intro a b c l m r ha hb hc hl hr
  have nonneg : ∀ k (j : Marks), Conv k → 0 ≤ B k j := by decide +kernel
  have cap : ∀ k (j : Marks), Conv k → D k j ≤ 1 := by decide +kernel
  have endcap : ∀ k (j : Marks), Conv k → j.tri=false → D k j ≤ 0 := by decide +kernel
  have := nonneg a l ha; have := nonneg b m hb; have := nonneg c r hc
  have := endcap a l ha hl; have := endcap c r hc hr; have := cap b m hb
  omega

end PolygonDissection.SharedFrameSector
#print axioms PolygonDissection.SharedFrameSector.feasible_of_sum
#print axioms PolygonDissection.SharedFrameSector.convex_triple
#print axioms PolygonDissection.SharedFrameSector.reflex_triple
#print axioms PolygonDissection.SharedFrameSector.outer_triple
