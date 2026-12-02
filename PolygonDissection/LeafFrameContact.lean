import PolygonDissection.LeafFrameInventory
import PolygonDissection.LeafSingleFlatLine
import PolygonDissection.CellKernelOrders

/-! Number the actual sectors starting at any dart. Only the two neighbors
of an exterior sector are required to touch its pair of supporting lines. -/
namespace PolygonDissection.LeafFrameContact
open Set ProblemStatement LeafRawPlacement LeafUnorientedFrame CellOwnerWitness
open CellKernelCount CellAngularFiber CellKernelOrders FiniteCycleOrder
open LeafFrameInventory SharedFrameSector
open scoped Classical
noncomputable section
variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane}

def seeds (w : Raw Q) (C : Finset Plane) (b : Bool) : Set (Bool × Frame) :=
  {v | ∃ d : Occurrence w.n w.s, d.1=none ∧ w.data.start d ∈ C ∧ v=(b,frame w d)}

def Touch (w : Raw Q) (b : Bool) (f : A → RigidMotion) (src : Set (Bool × Frame)) : Prop :=
  ∃ (d : Occurrence w.n w.s) (u : Frame) (L : Set Plane), d.1=none ∧
    mark f src (b,u)=true ∧ L ∈ u.lines ∧ L ∈ (frame w d).lines

theorem own (f : A → RigidMotion) (w : Raw Q) (C : Finset Plane) (b : Bool)
    (d : Occurrence w.n w.s) (he : d.1=none) (hc : w.data.start d ∈ C) :
    mark f (seeds w C b) (b,frame w d)=true :=
  decide_eq_true ⟨_,⟨d,he,hc,rfl⟩,.refl _⟩

theorem foreign (w : Raw Q) (b : Bool) (f : A → RigidMotion) (src : Set (Bool × Frame))
    (no : ¬ Touch w b f src) {p : Plane} (e d : Fiber w.data p) (he : e.val.1=none)
    (adj : ccw w.data p d=e ∨ ccw w.data p e=d) : mark f src (b,frame w d.val)=false := by
  cases h : mark f src (b,frame w d.val) with
  | false => rfl
  | true =>
    apply False.elim; apply no
    rcases adj with rfl|rfl
    · refine ⟨_,_,arm w p (ccw w.data p d),he,h,?_,?_⟩ <;> simp [at_fiber]
    · refine ⟨_,_,arm w p (ccw w.data p e),he,h,?_,?_⟩ <;> simp [at_fiber]

theorem carry_lines (f : A → RigidMotion) {u v : Bool × Frame} (e : Reaches f u v) :
    (∀ L ∈ u.2.lines, ∃ M ∈ v.2.lines, LeafSingleFlatLine.Reaches f (u.1,L) (v.1,M)) ∧
    (∀ M ∈ v.2.lines, ∃ L ∈ u.2.lines, LeafSingleFlatLine.Reaches f (u.1,L) (v.1,M)) := by
  induction e with
  | rel x y z =>
    obtain ⟨i,hx,hy,h⟩ := z
    constructor
    · intro L hl
      exact ⟨_,h ▸ ⟨L,hl,rfl⟩,.rel _ _ ⟨i,hx,hy,rfl⟩⟩
    · intro M hm
      rw [h] at hm
      obtain ⟨L,hl,rfl⟩ := hm
      exact ⟨_,hl,.rel _ _ ⟨i,hx,hy,rfl⟩⟩
  | refl =>
    exact ⟨fun L hl => ⟨L,hl,.refl _⟩,fun M hm => ⟨M,hm,.refl _⟩⟩
  | symm x y _ ih =>
    constructor
    · intro L hl; obtain ⟨M,hm,g⟩ := ih.2 L hl; exact ⟨M,hm,.symm _ _ g⟩
    · intro M hm; obtain ⟨L,hl,g⟩ := ih.1 M hm; exact ⟨L,hl,.symm _ _ g⟩
  | trans _ _ _ _ _ ih jh =>
    constructor
    · intro L hl; obtain ⟨M,hm,g⟩ := ih.1 L hl; obtain ⟨N,hn,j⟩ := jh.1 M hm
      exact ⟨N,hn,.trans _ _ _ g j⟩
    · intro N hn; obtain ⟨M,hm,j⟩ := jh.2 N hn; obtain ⟨L,hl,g⟩ := ih.2 M hm
      exact ⟨L,hl,.trans _ _ _ g j⟩

theorem positioned (w : Raw Q) (s : Raw U) (f : A → RigidMotion) (b c : Bool) (C : Finset Plane)
    (h : Touch s c f (seeds w C b)) :
    ∃ (d : Occurrence w.n w.s) (e : Occurrence s.n s.s), d.1=none ∧ w.data.start d∈C ∧ e.1=none ∧
      ∃ L ∈ (frame w d).lines, ∃ M ∈ (frame s e).lines, LeafSingleFlatLine.Reaches f (b,L) (c,M) := by
  obtain ⟨e,u,M,he,hmark,hu,hm⟩ := h
  obtain ⟨_,⟨d,hd,hc,rfl⟩,path⟩ := of_decide_eq_true hmark
  obtain ⟨L,hl,g⟩ := (carry_lines f path).2 M hu
  exact ⟨d,e,hd,hc,he,L,hl,M,hm,g⟩

theorem order (w : Raw Q) {p : Plane} (a : Fiber w.data p) {n : ℕ} (hn : degree w.data p=n)
    (np : 0<n) : ∃ e : Fin n ≃ Fiber w.data p, e ⟨0,np⟩=a ∧
      ∀ i : Fin n, ccw w.data p (e i)=e ⟨(i.val+1)%n,Nat.mod_lt _ np⟩ := by
  let S := vertexSet w.data p
  let mem : a.val ∈ S := (mem_vertexSet w.data p a.val).mpr a.property
  let changeFiber : ↥S ≃ Fiber w.data p := Equiv.subtypeEquivRight (fun d => mem_vertexSet w.data p d)
  have sz : S.card=n := by
    rw [← hn,degree_eq_card,← Nat.card_congr changeFiber,Nat.card_eq_fintype_card,Fintype.card_coe]
  subst n
  let h := (vertexCycle w.data p w.rotation).inv
  let num := numbering w.data.rho⁻¹ S h a.val mem
  let e := ((finCongr sz.symm).trans num).trans changeFiber
  refine ⟨e,Subtype.ext (numbering_zero _ S h a.val mem),fun i => Subtype.ext ?_⟩
  exact (numbering_step _ S h a.val mem ((finCongr sz.symm) i)).trans (by
    apply congrArg (fun k => (num k).val)
    apply Fin.ext
    change (i.val+1) % S.card = (i.val+1) % degree w.data p
    rw [sz])

end
end PolygonDissection.LeafFrameContact
#print axioms PolygonDissection.LeafFrameContact.positioned
#print axioms PolygonDissection.LeafFrameContact.order
