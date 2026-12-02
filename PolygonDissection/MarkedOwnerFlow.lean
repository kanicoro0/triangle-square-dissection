import PolygonDissection.LeafColoredCirculation

/-! Simultaneous support on any finite set of individually accessible
edges. The rational coordinates outside its allowed support stay zero. -/
namespace PolygonDissection.MarkedOwnerFlow
open LeafColoredCirculation
open scoped BigOperators

theorem simultaneous {E : Type*} (P : (E → ℚ) → Prop) (zero : P (fun _ => 0))
    (mix : ∀ x y k, P x → P y → P (fun j => x j + k*y j))
    (s : Finset E) (accessible : ∀ j ∈ s, ∃ y, P y ∧ y j ≠ 0) :
    ∃ x, P x ∧ ∀ j ∈ s, x j ≠ 0 := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨_,zero,by simp⟩
  | @insert e s fresh ih =>
    obtain ⟨x,hx,old⟩ := ih (fun j hj => accessible j (Finset.mem_insert_of_mem hj))
    obtain ⟨y,hy,he⟩ := accessible e (Finset.mem_insert_self _ _)
    obtain ⟨k,hk⟩ := ((insert e s).image fun j => -(x j)/y j).exists_not_mem
    refine ⟨_,mix x y k hx hy,?_⟩
    intro j hj eq
    by_cases h : y j = 0
    · have ne : j ≠ e := fun hh => he (hh ▸ h)
      exact old j ((Finset.mem_insert.mp hj).resolve_left ne) (by simpa [h] using eq)
    · apply hk
      apply Finset.mem_image.mpr
      exact ⟨j,hj,(div_eq_iff h).mpr (by linarith only [eq])⟩

variable {V E A : Type*} [Fintype E] [DecidableEq V] [DecidableEq A]
variable (u v : E → V) (owner : E → A)

theorem balanced_mix (x y : E → ℚ) (k : ℚ) (hx : Balanced u v owner x) (hy : Balanced u v owner y) :
    Balanced u v owner (fun j => x j + k*y j) := by
  have ind (p : Prop) [Decidable p] (a b : ℚ) :
      (if p then a+k*b else 0) = (if p then a else 0)+k*(if p then b else 0) := by split_ifs <;> simp
  constructor
  · intro i
    simp_rw [ind,show ∀ a b c d : ℚ, (a+k*b)-(c+k*d) = (a-c)+k*(b-d) by intros; ring]
    rw [Finset.sum_add_distrib,← Finset.mul_sum,hx.1,hy.1]; simp
  · intro i
    simp_rw [ind]; rw [Finset.sum_add_distrib,← Finset.mul_sum,hx.2,hy.2]; simp

theorem exact_support (allow : E → Prop) (witness : ∀ e, allow e →
    ∃ y, Balanced u v owner y ∧ y e ≠ 0 ∧ ∀ j, ¬ allow j → y j = 0) :
    ∃ y, Balanced u v owner y ∧ ∀ j, y j ≠ 0 ↔ allow j := by
  classical
  let P (y : E → ℚ) := Balanced u v owner y ∧ ∀ j, ¬ allow j → y j = 0
  have Z : P (fun _ => 0) := ⟨⟨by simp,by simp⟩,by simp⟩
  obtain ⟨y,hy,supp⟩ := simultaneous P Z (fun x y k hx hy =>
    ⟨balanced_mix u v owner x y k hx.1 hy.1,fun j h => by change x j + k*y j = 0; rw [hx.2 j h,hy.2 j h]; ring⟩)
    (Finset.univ.filter allow) (by
      intro j hj; obtain ⟨y,b,n,k⟩ := witness j (Finset.mem_filter.mp hj).2
      exact ⟨y,⟨b,k⟩,n⟩)
  exact ⟨y,hy.1,fun j => ⟨fun h => by_contra (fun hn => h (hy.2 j hn)),
    fun h => supp j (Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩)⟩⟩

end PolygonDissection.MarkedOwnerFlow
#print axioms PolygonDissection.MarkedOwnerFlow.exact_support
