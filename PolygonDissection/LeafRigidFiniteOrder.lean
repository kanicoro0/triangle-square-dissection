import PolygonDissection.RigidRayAction
import Mathlib.GroupTheory.Perm.Cycle.Basic

/-! A planar rigid motion permuting a finite set of at least two points
has finite order, including orientation-reversing motions. -/
namespace PolygonDissection.LeafRigidFiniteOrder
open ProblemStatement RigidRayAction
open scoped ComplexConjugate
noncomputable section

private theorem disp_inj (p : Plane) : Function.Injective (fun x => displacement x p) := by
  intro x y h
  obtain ⟨hx,hy⟩ := Complex.ext_iff.mp h
  exact Prod.ext (sub_left_inj.mp hx) (sub_left_inj.mp hy)

theorem square_identity (f : RigidMotion) (p r : Plane) (ne : p ≠ r)
    (hp : f.toEquiv p = p) (hr : f.toEquiv r = r) : f.toEquiv ^ 2 = 1 := by
  obtain ⟨q,hq,h | h⟩ := action_at f p
  · have hn : displacement r p ≠ 0 := by
      intro he
      exact ne ((disp_inj p) (show displacement p p = displacement r p by rw [he]; simp [displacement]; rfl))
    have fix := h r
    rw [hr,hp] at fix
    have eq : q = 1 := mul_right_cancel₀ hn (fix.symm.trans (one_mul _).symm)
    ext x : 1
    change f.toEquiv (f.toEquiv x) = x
    apply disp_inj p
    have hfix (y : Plane) : displacement (f.toEquiv y) p = displacement y p := by simpa [hp,eq] using h y
    exact (hfix _).trans (hfix x)
  · have norm : q * conj q = 1 := by rw [Complex.mul_conj,Complex.normSq_eq_norm_sq,hq]; norm_num
    ext x : 1
    change f.toEquiv (f.toEquiv x) = x
    apply disp_inj p
    change displacement _ p = displacement x p
    simp_rw [hp] at h
    rw [h (f.toEquiv x),h x,map_mul,← mul_assoc,norm,one_mul]
    simp

theorem finite_order (f : RigidMotion) (S : Finset Plane)
    (size : ∃ p ∈ S, ∃ q ∈ S, p ≠ q) (inv : ∀ p, f.toEquiv p ∈ S ↔ p ∈ S) :
    IsOfFinOrder f.toEquiv := by
  classical
  let k := Equiv.Perm.subtypePerm f.toEquiv (fun x => (inv x).symm)
  let n := orderOf k
  have fix (p : Plane) (hp : p ∈ S) : (f.toEquiv ^ n) p = p := by
    rw [← Equiv.Perm.subtypePerm_apply_pow_of_mem (fun x => (inv x).symm) hp]
    change ((k ^ orderOf k) ⟨p,hp⟩ : ↥S).val = p
    rw [pow_orderOf_eq_one]; rfl
  have rigid (m : ℕ) : ∀ x y, sqDist ((f.toEquiv^m) x) ((f.toEquiv^m) y) = sqDist x y := by
    induction m with
    | zero => intro x y; rfl
    | succ m ih => intro x y; rw [pow_succ']; exact (f.preserves _ _).trans (ih x y)
  obtain ⟨p,hp,q,hq,ne⟩ := size
  have twice := square_identity ⟨_,rigid n⟩ p q ne (fix _ hp) (fix _ hq)
  exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n*2,Nat.mul_pos (orderOf_pos k) (by decide),by
    rw [pow_mul]; exact twice⟩
end
end PolygonDissection.LeafRigidFiniteOrder
#print axioms PolygonDissection.LeafRigidFiniteOrder.finite_order
