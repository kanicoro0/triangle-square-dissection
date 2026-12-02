import PolygonDissection.CellKernelOrders

/-! The actual exterior word: one vertex for each retained exterior
dart, traversed opposite the exterior-face direction. Counting uses the
same raw V and the already verified bCount, rather than an independent
enumeration of boundary vertices. Draft pending build and audit. -/
namespace PolygonDissection.CellKernelWord
open Set
open scoped BigOperators
open CellOwnerWitness CellFaceOrder DirectedCells CellIncidence
open CellKernelCount CellKernelIntervals CellKernelFaces CellKernelMarking
open CellKernelNumbering CellKernelOrders
open AffineSectorTransport GeometricSubdivision LocalPolygonGeometry
noncomputable section

variable {A : Type*} [Fintype A]
  {n : Option A → ℕ} {v : ∀ i, Fin (n i) → Plane}
  {s : ∀ i, Fin (n i) → Finset ℝ} {Q : Option A → Set Plane}
variable (D : Data n v s Q) (corners V : Finset Plane)
local instance (p : Prop) : Decidable p := Classical.propDecidable p

abbrev OuterPoint :=
  {p : ↥V // onExterior D p.val ∧ keep D corners p.val}

abbrev OuterDart :=
  ↥(faceSet D (keep D corners) none)

local instance : Fintype (OuterDart D corners) := Fintype.ofFinite _

def pointOf (hends : ∀ d, D.start d ∈ V) (a : OuterDart D corners) :
    OuterPoint D corners V :=
  ⟨⟨D.start a.val.val,hends a.val.val⟩,
    ⟨a.val.val,rfl,(mem_faceSet D (keep D corners) none a.val).mp a.property⟩,
    a.val.property⟩

theorem pointOf_bijective (hends : ∀ d, D.start d ∈ V) :
    Function.Bijective (pointOf D corners V hends) := by
  constructor
  · intro a b h
    have hs := congrArg (fun p : OuterPoint D corners V => p.val.val) h
    have ha := (mem_faceSet D (keep D corners) none a.val).mp a.property
    have hb := (mem_faceSet D (keep D corners) none b.val).mp b.property
    apply Subtype.ext
    apply Subtype.ext
    exact same_start_owner D _ _ hs (ha.trans hb.symm)
  · intro p
    obtain ⟨d,hd,ho⟩ := p.property.1
    let a : Retained D (keep D corners) := ⟨d,hd.symm ▸ p.property.2⟩
    refine ⟨⟨a,(mem_faceSet D (keep D corners) none a).mpr ho⟩,?_⟩
    apply Subtype.ext
    apply Subtype.ext
    exact hd

def pointEquiv (hends : ∀ d, D.start d ∈ V) :
    OuterDart D corners ≃ OuterPoint D corners V :=
  Equiv.ofBijective _ (pointOf_bijective D corners V hends)

theorem outer_port_sum :
    (∑ p : OuterPoint D corners V, ports D p.val.val) = bCount D V := by
  classical
  symm
  unfold bCount
  apply Finset.sum_congr_set
    {p : ↥V | onExterior D p.val ∧ keep D corners p.val}
  · intro p hp
    exact if_pos hp.1
  · intro p hp
    by_cases ho : onExterior D p.val
    · have hk : ¬ keep D corners p.val := fun h => hp ⟨ho,h⟩
      obtain ⟨a,ha,hao⟩ := ho
      have hlo := degree_ge_two D p.val a ha
      have hhi : ¬ 3 ≤ degree D p.val := fun h => hk (Or.inr h)
      have hd : degree D p.val=2 := by omega
      rw [if_pos ⟨a,ha,hao⟩,exterior_ports D _ a ha hao,hd]
      rfl
    · simp [ho]

/-- No artificial flat vertex contributes to the corner count.
All marked corners must actually be in V on the exterior face. -/
theorem outer_corner_sum
    (hc : ∀ p ∈ corners, p ∈ V ∧ onExterior D p) :
    (∑ p : OuterPoint D corners V, if p.val.val ∈ corners then (1:ℕ) else 0) =
      corners.card := by
  classical
  let T := {p : OuterPoint D corners V // p.val.val ∈ corners}
  let e : T ≃ ↥corners :=
    { toFun := fun p => ⟨p.val.val.val,p.property⟩
      invFun := fun p => ⟨⟨⟨p.val,(hc p.val p.property).1⟩,
        (hc p.val p.property).2,Or.inl p.property⟩,p.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have he := Fintype.card_congr e
  rw [Fintype.card_coe] at he
  have hs : (∑ p : OuterPoint D corners V, if p.val.val ∈ corners then (1:ℕ) else 0) =
      ∑ _p : T, (1:ℕ) := by
    apply Finset.sum_congr_set {p : OuterPoint D corners V | p.val.val ∈ corners}
    · intro p hp
      exact if_pos hp
    · intro p hp
      exact if_neg hp
  rw [hs]
  simpa using he

variable (hhit : ∀ i, ∃ b : FaceCell (s i), keep D corners (D.start ⟨i,b⟩))
variable (a : Retained D (keep D corners)) (ha : a.val.1=none)

def wordOrder (hends : ∀ d, D.start d ∈ V) :
    Fin (faceSet D (keep D corners) none).card ≃ OuterPoint D corners V :=
  (reverseFaceOrder D (keep D corners) hhit (keep_degree_two D corners) none a ha).trans
    (pointEquiv D corners V hends)

def word (hends : ∀ d, D.start d ∈ V) : List (Bool × Nat) :=
  List.ofFn (fun j =>
    let p := wordOrder D corners V hhit a ha hends j
    (decide (p.val.val ∈ corners),ports D p.val.val))

theorem word_length (hends : ∀ d, D.start d ∈ V) :
    (word D corners V hhit a ha hends).length =
      (faceSet D (keep D corners) none).card := by
  simp [word]

theorem word_branches (hends : ∀ d, D.start d ∈ V) :
    ((word D corners V hhit a ha hends).map Prod.snd).sum = bCount D V := by
  unfold word
  rw [List.map_ofFn,List.sum_ofFn]
  calc
    _ = ∑ p : OuterPoint D corners V, ports D p.val.val :=
      Fintype.sum_equiv (wordOrder D corners V hhit a ha hends) _ _ (fun _ => rfl)
    _ = _ := outer_port_sum D corners V

theorem word_corners (hends : ∀ d, D.start d ∈ V)
    (hc : ∀ p ∈ corners, p ∈ V ∧ onExterior D p) :
    ((word D corners V hhit a ha hends).map (fun x => if x.1 then 1 else 0)).sum =
      corners.card := by
  unfold word
  rw [List.map_ofFn,List.sum_ofFn]
  calc
    _ = ∑ p : OuterPoint D corners V, if p.val.val ∈ corners then (1:ℕ) else 0 := by
      apply Fintype.sum_equiv (wordOrder D corners V hhit a ha hends)
      intro j
      simp
    _ = _ := outer_corner_sum D corners V hc

/-- Every entry is one of the five historical alphabet letters:
a corner with 0..2 ports or a side vertex with 1..2 ports. -/
theorem word_alphabet (hends : ∀ d, D.start d ∈ V)
    (hthree : Fintype.card A=3) :
    ∀ x ∈ word D corners V hhit a ha hends,
      x ∈ ([(true,0),(true,1),(true,2),(false,1),(false,2)] : List (Bool × Nat)) := by
  intro x hx
  unfold word at hx
  obtain ⟨j,rfl⟩ := List.mem_ofFn.mp hx
  let p := wordOrder D corners V hhit a ha hends j
  change (decide (p.val.val ∈ corners),ports D p.val.val) ∈ _
  obtain ⟨d,hd,ho⟩ := p.property.1
  have hupper := boundary_port_upper D d ho hthree
  rw [hd] at hupper
  by_cases hc : p.val.val ∈ corners
  · rw [decide_eq_true hc]
    have he : ports D p.val.val=0 ∨ ports D p.val.val=1 ∨ ports D p.val.val=2 := by omega
    rcases he with h|h|h <;> simp [h]
  · have hk : keep D corners (D.start d) := hd.symm ▸ p.property.2
    have hnc : D.start d ∉ corners := by rwa [hd]
    have hlo := side_retained_port_positive D corners d ho hk hnc
    rw [hd] at hlo
    rw [decide_eq_false hc]
    have he : ports D p.val.val=1 ∨ ports D p.val.val=2 := by omega
    rcases he with h|h <;> simp [h]

end
end PolygonDissection.CellKernelWord
