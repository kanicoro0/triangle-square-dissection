import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-! Local endpoint obstructions. Measure angles in units of π and retain
the integer winding and the exponent of the relative rotation. -/
namespace PolygonDissection.ExteriorBlockPhase
noncomputable section

def rationalLine : Submodule ℚ ℝ where
  carrier := Set.range ((↑) : ℚ → ℝ)
  zero_mem' := ⟨0, Rat.cast_zero⟩
  add_mem' := by rintro _ _ ⟨a,rfl⟩ ⟨b,rfl⟩; exact ⟨a+b, Rat.cast_add ..⟩
  smul_mem' := by rintro a _ ⟨b,rfl⟩; exact ⟨a*b, by simp [Rat.smul_def]⟩

theorem mem_line {x : ℝ} : x ∈ rationalLine ↔ ∃ q : ℚ, (q:ℝ) = x := Iff.rfl

/-- The positive-sign pairing of two reversely matched leaves on the
same triangle side realizes an odd multiple of π. -/
theorem rotation_rational {δ : ℝ} {n k : ℤ}
    (half : (n:ℝ)*δ = 2*(k:ℝ)+1) : δ ∈ rationalLine := by
  have hn : n ≠ 0 := by
    rintro rfl
    have e : (0:ℤ)=2*k+1 := by exact_mod_cast (by simpa using half : (0:ℝ)=2*(k:ℝ)+1)
    omega
  refine ⟨(2*(k:ℚ)+1)/(n:ℚ),?_⟩
  push_cast
  apply (div_eq_iff (by exact_mod_cast hn : (n:ℝ) ≠ 0)).mpr
  linarith only [half,mul_comm δ (n:ℝ)]

def Signed (negative : Bool) (x : ℝ) := if negative then -x else x

/-- One row, after subtracting its integral rotation term and the known
rational side/endpoint offsets. Handles traversal in either direction. -/
theorem row_iff {x y δ : ℝ} {negative : Bool} {n : ℤ} {c : ℚ}
    (hδ : δ ∈ rationalLine) (row : y = Signed negative x + (n:ℝ)*δ + c) :
    y ∈ rationalLine ↔ x ∈ rationalLine := by
  obtain ⟨d,rfl⟩ := mem_line.mp hδ
  cases negative <;> simp only [Signed,Bool.false_eq_true,if_false,if_true] at row
  · constructor
    · rintro ⟨v,h⟩
      refine ⟨v-(n:ℚ)*d-c,?_⟩
      push_cast
      linarith only [row,show (v:ℝ)=y from h]
    · rintro ⟨v,h⟩
      exact ⟨v+(n:ℚ)*d+c,by push_cast; linarith only [row,show (v:ℝ)=x from h]⟩
  · constructor
    · rintro ⟨v,h⟩
      exact ⟨(n:ℚ)*d+c-v,by push_cast; linarith only [row,show (v:ℝ)=y from h]⟩
    · rintro ⟨v,h⟩
      exact ⟨-v+(n:ℚ)*d+c,by push_cast; linarith only [row,show (v:ℝ)=x from h]⟩

/-- No phase grid, internal anchoring search, word-length bound, or
finite-order case split. Only the rows on actual matched paths are used. -/
theorem all_rational {G : Type*} (x : G → ℝ) (δ : ℝ) (E : G → G → Prop)
    (row : ∀ u v, E u v → ∃ (s : Bool) (n : ℤ) (c : ℚ),
      x v = Signed s (x u) + (n:ℝ)*δ+c)
    (half : ∃ n k : ℤ, (n:ℝ)*δ = 2*(k:ℝ)+1)
    (anchor : ∃ (g : G) (j : ℤ) (c : ℚ), x g = -x g + (j:ℝ)*δ+c)
    (connected : ∀ u v, Relation.EqvGen E u v) :
    δ ∈ rationalLine ∧ ∀ g, x g ∈ rationalLine := by
  obtain ⟨n,k,hn⟩ := half
  have hd := rotation_rational hn
  obtain ⟨g,j,c,hg⟩ := anchor
  have hbase : x g ∈ rationalLine := by
    obtain ⟨d,hh⟩ := mem_line.mp hd
    refine ⟨((j:ℚ)*d+c)/2,?_⟩
    push_cast
    rw [← hh] at hg
    linarith only [hg]
  have transport {u v} (h : Relation.EqvGen E u v) : x u ∈ rationalLine ↔ x v ∈ rationalLine := by
    induction h with
    | rel u v e =>
      obtain ⟨s,m,q,hq⟩ := row u v e
      exact (row_iff hd hq).symm
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ij => exact ih.trans ij
  exact ⟨hd,fun v => (transport (connected g v)).mp hbase⟩

end
end PolygonDissection.ExteriorBlockPhase
#print axioms PolygonDissection.ExteriorBlockPhase.all_rational
