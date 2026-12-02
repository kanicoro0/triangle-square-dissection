import PolygonDissection.LeafComponentBalance
import PolygonDissection.ScalarDescent

/-! One homogeneous system over the rationals, with a row per actual
vertex and one per owner. Algebraic elimination can ignore angle values. -/
namespace PolygonDissection.LeafColoredCirculation
open scoped BigOperators
noncomputable section

variable {V E A : Type*} [Fintype E] [DecidableEq V] [DecidableEq A]
variable (u v : E → V) (owner : E → A)

def Balanced (y : E → ℚ) : Prop :=
  (∀ x, (∑ j, ((if u j = x then y j else 0) - (if v j = x then y j else 0))) = 0) ∧
  (∀ i, (∑ j, if owner j = i then y j else 0) = 0)

theorem descend (w : E → ℝ) (e : E) (hn : ∀ q : ℚ, w e ≠ q)
    (vertices : ∀ x, ∃ k : ℤ, LeafComponentBalance.demand u v w x = k)
    (owners : ∀ i, ∃ k : ℤ, (∑ j, if owner j = i then w j else 0) = k) :
    ∃ y : E → ℚ, y e = 1 ∧ Balanced u v owner y ∧
      ∀ j, (∃ q : ℚ, w j = q) → y j = 0 := by
  classical
  let z : Fin 2 → ℝ := ![1,w e]
  have ind : LinearIndependent ℚ z := by
    apply (LinearIndependent.pair_iff' (one_ne_zero : (1:ℝ) ≠ 0)).mpr
    intro q eq
    apply hn q
    simpa using eq.symm
  obtain ⟨L,hL⟩ := ScalarDescent.exists_coordinate_functional z ind 1
  have zero : L 1 = 0 := by simpa [z] using hL 0
  have one : L (w e) = 1 := by simpa [z] using hL 1
  have kill (q : ℚ) : L (q:ℝ) = 0 := by
    have h := L.map_smul q (1:ℝ)
    simpa [zero] using h
  have killZ (k : ℤ) : L (k:ℝ) = 0 := by exact_mod_cast kill (k:ℚ)
  refine ⟨fun j => L (w j),one,⟨?_,?_⟩,?_⟩
  · intro x
    obtain ⟨k,hk⟩ := vertices x
    have h := congrArg L hk
    unfold LeafComponentBalance.demand at h
    simpa [map_sum,map_sub,apply_ite L,killZ] using h
  · intro i
    obtain ⟨k,hk⟩ := owners i
    have h := congrArg L hk
    simpa [map_sum,apply_ite L,killZ] using h
  · rintro j ⟨q,hq⟩
    change L (w j) = 0
    rw [hq,kill]

end
end PolygonDissection.LeafColoredCirculation

#print axioms PolygonDissection.LeafColoredCirculation.descend
