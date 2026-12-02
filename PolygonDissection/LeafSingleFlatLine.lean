import PolygonDissection.LeafAffineLineParity

/-! The sole real flat pass must lie in an orbit of an actual exterior
supporting line. The words transport the full line, with either parity. -/
namespace PolygonDissection.LeafSingleFlatLine
open Set ProblemStatement LeafRawPlacement LeafUnorientedFrame LeafAffineLineParity
open LeafRigidCorners CellOwnerWitness CellKernelCount CellKernelMarking CellKernelIntervals
open CellBoundaryTrueReadout CellBoundaryChain LeafProjectedArea
open scoped BigOperators Classical
noncomputable section

variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane}
abbrev Ends (w : Raw Q) (C : Finset Plane) := Retained w.data (augmented w.data C)
abbrev Pass (w : Raw Q) (C : Finset Plane) :=
  {a : Ends w C // stop w.data (augmented w.data C) a = false}
def passValue (w : Raw Q) (C : Finset Plane) (m : Set Plane → ZMod 2) (x : Pass w C) :=
  m (support w x.val.val)
def Covers (w : Raw Q) (C : Finset Plane) := ∀ d : Occurrence w.n w.s, d.1 = none →
  trueCorner (Q d.1) (w.data.start d) → w.data.start d ∈ C

theorem zero_exterior (w : Raw Q) (C : Finset Plane) (m : Set Plane → ZMod 2)
    (outside : ∀ a : Ends w C, a.val.1=none → m (support w a.val)=0) :
    boundary w C m = ∑ x, passValue w C m x := by
  classical
  let keep := augmented w.data C
  let pick := fun a : Ends w C => stop w.data keep a = false
  let v := fun a : Ends w C => m (support w a.val)
  change _ = ∑ x : Subtype pick, v x.val
  rw [← Finset.sum_subtype (Finset.univ.filter pick) (fun a => by simp [pick]) v,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro a _
  by_cases he : a.val.1=none
  · simp [pick,stop,he,v,outside a he]
  · by_cases ht : trueCorner (Q a.val.1) (w.data.start a.val) <;> simp [pick,stop,he,ht,v]

private theorem subsingleton_sum {X Y : Type*} [Fintype X] [Fintype Y]
    (u : X → ZMod 2) (v : Y → ZMod 2) (eq : ∑ x, u x = ∑ y, v y)
    (few : Subsingleton (X ⊕ Y)) (x : X ⊕ Y) : Sum.elim u v x = 0 := by
  classical
  let g := Sum.elim u v
  have zero : (∑ x, g x) = 0 := by
    rw [Fintype.sum_sum_type]
    change (∑ x, u x)+(∑ y, v y)=0
    rw [eq,← two_mul,show (2 : ZMod 2)=0 by decide,zero_mul]
  have e : (∑ y, g y) = g x := Finset.sum_eq_single x
    (fun y _ ne => (ne (few.elim y x)).elim) (by simp)
  exact e.symm.trans zero

theorem unique_vanishes (t : Raw Q) (s : Raw U) (T S : Finset Plane)
    (ct : Covers t T) (cs : Covers s S) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' Q (some i)=U (some i))
    (m n : Set Plane → ZMod 2) (transport : ∀ i L, n ((f i).toEquiv '' L) = m L)
    (ot : ∀ a : Ends t T, a.val.1=none → m (support t a.val)=0)
    (os : ∀ a : Ends s S, a.val.1=none → n (support s a.val)=0)
    (few : Subsingleton (Pass t T ⊕ Pass s S)) :
    ∀ x : Pass t T ⊕ Pass s S, Sum.elim (passValue t T m) (passValue s S n) x = 0 := by
  have tEq := (count_boundary t T ct m).trans (zero_exterior t T m ot)
  have sEq := (count_boundary s S cs n).trans (zero_exterior s S n os)
  exact subsingleton_sum _ _ (tEq.symm.trans ((total_congr t s f hf m n transport).trans sEq)) few

def Step (f : A → RigidMotion) (u v : Bool × Set Plane) : Prop :=
  ∃ i, u.1=false ∧ v.1=true ∧ v.2=(f i).toEquiv '' u.2
abbrev Reaches (f : A → RigidMotion) := Relation.EqvGen (Step f)

def exteriorLines (w : Raw Q) (C : Finset Plane) : Set (Set Plane) :=
  {L | ∃ a : Ends w C, a.val.1=none ∧ support w a.val=L}

theorem touches (t : Raw Q) (s : Raw U) (T S : Finset Plane)
    (ct : Covers t T) (cs : Covers s S) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' Q (some i)=U (some i))
    (few : Subsingleton (Pass t T ⊕ Pass s S)) (x : Pass t T ⊕ Pass s S) :
    let target := Sum.elim (fun a : Pass t T => (false,support t a.val.val))
      (fun a : Pass s S => (true,support s a.val.val)) x
    ∃ y : Bool × Set Plane, (if y.1 then y.2 ∈ exteriorLines s S else y.2 ∈ exteriorLines t T) ∧
      Reaches f y target := by
  classical
  let seed (y : Bool × Set Plane) := if y.1 then y.2 ∈ exteriorLines s S else y.2 ∈ exteriorLines t T
  let hit (z : Bool × Set Plane) := ∃ y, seed y ∧ Reaches f y z
  let v (b : Bool) (L : Set Plane) : ZMod 2 := if hit (b,L) then 0 else 1
  have mark (z : Bool × Set Plane) (hz : seed z) : hit z := ⟨z,hz,.refl _⟩
  have tr (i : A) (L : Set Plane) : v true ((f i).toEquiv '' L) = v false L := by
    have step : Reaches f (false,L) (true,(f i).toEquiv '' L) := .rel _ _ ⟨i,rfl,rfl,rfl⟩
    have iff : hit (true,(f i).toEquiv '' L) ↔ hit (false,L) := by
      constructor <;> rintro ⟨y,hy,r⟩
      · exact ⟨y,hy,.trans _ _ _ r (.symm _ _ step)⟩
      · exact ⟨y,hy,.trans _ _ _ r step⟩
    simp only [v,iff]
  have zero := unique_vanishes t s T S ct cs f hf _ _ tr
    (fun a he => if_pos (mark (false,support t a.val) ⟨a,he,rfl⟩))
    (fun a he => if_pos (mark (true,support s a.val) ⟨a,he,rfl⟩)) few x
  cases x with
  | inl a =>
    change v false (support t a.val.val)=0 at zero
    by_contra hn
    exact one_ne_zero ((if_neg hn : v false (support t a.val.val) = 1).symm.trans zero)
  | inr a =>
    change v true (support s a.val.val)=0 at zero
    by_contra hn
    exact one_ne_zero ((if_neg hn : v true (support s a.val.val) = 1).symm.trans zero)

end
end PolygonDissection.LeafSingleFlatLine
#print axioms PolygonDissection.LeafSingleFlatLine.touches
