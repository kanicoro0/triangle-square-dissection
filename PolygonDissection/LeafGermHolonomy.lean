import PolygonDissection.LeafMarkedGerm

/-! Products along actual chains preserve pointed germs. A closed such
product is an involution or the identity, independently of word length. -/
namespace PolygonDissection.LeafGermHolonomy
open ProblemStatement LeafRawPlacement CellOwnerWitness CellKernelCount LeafMarkedGerm
open RigidRayAction
open scoped ComplexConjugate
noncomputable section

structure Germ where
  base : Plane
  ends : Set Plane

def germ {A : Type*} [Fintype A] {Q : Option A → Set Plane} (t : Raw Q)
    (d : Occurrence t.n t.s) : Germ := ⟨t.data.start d,tips t d⟩

def Carries (u v : Germ) (g : Equiv.Perm Plane) : Prop :=
  g u.base = v.base ∧ g '' u.ends = v.ends

theorem along_owner {A B : Type*} [Fintype A] [Fintype B]
    {Q : Option A → Set Plane} {U : Option B → Set Plane} (t : Raw Q) (s : Raw U)
    (d : Occurrence t.n t.s) (e : Occurrence s.n s.s) (f : RigidMotion)
    (ho : U e.1 = f.toEquiv '' Q d.1) (hp : s.data.start e = f.toEquiv (t.data.start d)) :
    Carries (germ t d) (germ s e) f.toEquiv :=
  ⟨hp.symm,tips_image t s d e f ho hp⟩

theorem across_two {A : Type*} [Fintype A] {Q : Option A → Set Plane} (t : Raw Q)
    (p : Plane) (h : degree t.data p = 2) (d e : CellAngularFiber.Fiber t.data p) :
    Carries (germ t d.val) (germ t e.val) 1 :=
  ⟨d.property.trans e.property.symm, by simpa using degree_two_tips t p h d e⟩

theorem join {u v w : Germ} {g h : Equiv.Perm Plane}
    (a : Carries u v g) (b : Carries v w h) : Carries u w (g.trans h) := by
  constructor
  · exact (congrArg h a.1).trans b.1
  · change (h ∘ g) '' u.ends = w.ends
    exact (Set.image_image h g u.ends).symm.trans ((congrArg (fun z => h '' z) a.2).trans b.2)

private theorem disp_inj (p : Plane) : Function.Injective (fun x => displacement x p) := by
  intro x y h
  obtain ⟨hx,hy⟩ := Complex.ext_iff.mp h
  exact Prod.ext (sub_left_inj.mp hx) (sub_left_inj.mp hy)

theorem closed_square (f : RigidMotion) (p a b : Plane) (ne : p ≠ a)
    (h : Carries ⟨p,{a,b}⟩ ⟨p,{a,b}⟩ f.toEquiv) : f.toEquiv ^ 2 = 1 := by
  obtain ⟨hp,hs⟩ := h
  change f.toEquiv p = p at hp
  change f.toEquiv '' {a,b} = {a,b} at hs
  have mem (x : Plane) (hx : x ∈ ({a,b} : Set Plane)) : f.toEquiv x = a ∨ f.toEquiv x = b := by
    have hh := Set.mem_image_of_mem f.toEquiv hx
    rwa [hs] at hh
  have ha : f.toEquiv (f.toEquiv a) = a := by
    rcases mem a (by simp) with e | e
    · rw [e,e]
    · rcases mem b (by simp) with z | z
      · rw [e,z]
      · have ab := f.toEquiv.injective (e.trans z.symm)
        simpa [ab,z] using e
  obtain ⟨q,hq,act | act⟩ := action_at f p
  · simp_rw [hp] at act
    have d : displacement a p ≠ 0 := by
      intro he
      exact ne ((disp_inj p) (show displacement p p = displacement a p by rw [he]; simp [displacement]; rfl))
    have fixed := act (f.toEquiv a)
    rw [ha,act a,← mul_assoc] at fixed
    have qq : q*q = 1 := mul_right_cancel₀ d (fixed.symm.trans (one_mul _).symm)
    ext x : 1
    apply disp_inj p
    change displacement (f.toEquiv (f.toEquiv x)) p = displacement x p
    rw [act,act,← mul_assoc,qq,one_mul]
  · simp_rw [hp] at act
    have norm : q * conj q = 1 := by rw [Complex.mul_conj,Complex.normSq_eq_norm_sq,hq]; norm_num
    ext x : 1
    apply disp_inj p
    change displacement (f.toEquiv (f.toEquiv x)) p = displacement x p
    rw [act,act,map_mul,← mul_assoc,norm,one_mul]
    simp

end
end PolygonDissection.LeafGermHolonomy
#print axioms PolygonDissection.LeafGermHolonomy.closed_square
#print axioms PolygonDissection.LeafGermHolonomy.join
