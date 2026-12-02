import PolygonDissection.LeafColoredCirculation
import Mathlib.GroupTheory.Perm.Finite

/-! If a nonzero owner-balanced corner flow uses only two owners, their
relative motion permutes a finite set of at least two actual positions. -/
namespace PolygonDissection.LeafTwoOwnerSupport
open scoped BigOperators
noncomputable section

variable {G : Type*} [AddCommGroup G]
variable {E X A : Type*} [Fintype E] [DecidableEq X] [DecidableEq A]

private theorem another {D : Type*} [DecidableEq D] (g : E → D) (y : E → G)
    (e : E) (he : y e ≠ 0) (zero : (∑ j, if g j = g e then y j else 0) = 0) :
    ∃ j, j ≠ e ∧ g j = g e ∧ y j ≠ 0 := by
  classical
  by_contra! no
  rw [Finset.sum_eq_single e] at zero
  · exact he (by simpa using zero)
  · intro j _ hj
    split_ifs with hg
    · exact no j hj hg
    · rfl
  · simp

theorem invariant_support (src : E → X) (own : E → A) (f : A → X ≃ X)
    (distinct : Function.Injective (fun e => (own e, src e)))
    (y : E → G) (e : E) (one : y e ≠ 0) (a b : A)
    (two : ∀ j, y j ≠ 0 → own j = a ∨ own j = b)
    (outgoing : ∀ z, (∑ j, if src j = src z then y j else 0) = 0)
    (incoming : ∀ z, (∑ j, if f (own j) (src j) = f (own z) (src z) then y j else 0) = 0)
    (ownerSum : ∀ k, (∑ j, if own j = k then y j else 0) = 0) :
    ∃ S : Finset X, (∃ p ∈ S, ∃ q ∈ S, p ≠ q) ∧
      ∀ p, (f b).symm (f a p) ∈ S ↔ p ∈ S := by
  classical
  let dst (j : E) := f (own j) (src j)
  let active (g : E → X) (k : A) (p : X) := ∃ j, own j = k ∧ g j = p ∧ y j ≠ 0
  have same (g : E → X) (inj : Function.Injective (fun j => (own j,g j)))
      (zero : ∀ z, (∑ j, if g j = g z then y j else 0) = 0) (p : X) :
      active g a p ↔ active g b p := by
    have swap {c d : A} (cover : ∀ j, y j ≠ 0 → own j = c ∨ own j = d)
        (h : active g c p) : active g d p := by
      obtain ⟨i,hi,hp,hy⟩ := h
      obtain ⟨j,ne,hj,hn⟩ := another g y i hy (zero i)
      rcases cover j hn with hc | hd
      · exact (ne (inj (Prod.ext (hc.trans hi.symm) hj))).elim
      · exact ⟨j,hd,hj.trans hp,hn⟩
    exact ⟨swap two,swap (fun j h => (two j h).symm)⟩
  have sT := same src distinct outgoing
  have sS := same dst (by
    intro i j h
    have ho := congrArg Prod.fst h
    have hx : f (own i) (src i) = f (own j) (src j) := congrArg Prod.snd h
    change own i = own j at ho
    rw [ho] at hx
    exact distinct (Prod.ext ho ((f _).injective hx))) incoming
  have move (k : A) (p : X) : active dst k (f k p) ↔ active src k p := by
    constructor
    · rintro ⟨j,hk,hp,hn⟩
      change f (own j) (src j) = f k p at hp
      rw [hk] at hp
      exact ⟨j,hk,(f k).injective hp,hn⟩
    · rintro ⟨j,hk,hp,hn⟩
      exact ⟨j,hk,by simp [dst,hk,hp],hn⟩
  let S := (Finset.univ.filter (fun j => own j = a ∧ y j ≠ 0)).image src
  have mem (p : X) : p ∈ S ↔ active src a p := by
    simp [S,active,and_assoc,and_left_comm,and_comm]
  obtain ⟨j,hj,ho,hn⟩ := another own y e one (ownerSum (own e))
  have named (j : E) (hn : y j ≠ 0) : src j ∈ S := by
    apply (mem _).mpr
    rcases two j hn with ha | hb
    · exact ⟨j,ha,rfl,hn⟩
    · exact (sT _).mpr ⟨j,hb,rfl,hn⟩
  refine ⟨S,⟨src j,named j hn,src e,named e one,fun h => hj (distinct (Prod.ext ho h))⟩,?_⟩
  intro p
  rw [mem,mem,sT,← move b,Equiv.apply_symm_apply,← sS,move]
end
end PolygonDissection.LeafTwoOwnerSupport
#print axioms PolygonDissection.LeafTwoOwnerSupport.invariant_support
