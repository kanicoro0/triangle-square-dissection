import PolygonDissection.CellKernelWord

/-! The actual exterior word: one vertex for each retained exterior
dart, traversed opposite the exterior-face direction. Counting uses the
same raw V and the already verified bCount, rather than an independent
enumeration of boundary vertices. Draft pending build and audit. -/
namespace PolygonDissection.CellKernelDirectProfile
open Set
open scoped BigOperators
open CellOwnerWitness CellFaceOrder DirectedCells CellIncidence
open CellKernelCount CellKernelIntervals CellKernelFaces CellKernelMarking
open CellKernelNumbering CellKernelOrders CellKernelWord
open AffineSectorTransport GeometricSubdivision LocalPolygonGeometry
noncomputable section

variable {A : Type*} [Fintype A]
  {n : Option A → ℕ} {v : ∀ i, Fin (n i) → Plane}
  {s : ∀ i, Fin (n i) → Finset ℝ} {Q : Option A → Set Plane}
variable (D : Data n v s Q) (corners V : Finset Plane)

variable (hhit : ∀ i, ∃ b : FaceCell (s i), keep D corners (D.start ⟨i,b⟩))
variable (a : Retained D (keep D corners)) (ha : a.val.1=none)
variable (hends : ∀ d, D.start d ∈ V)

/-- The direct word supplies the entire outer profile when there are
no interior trivalent vertices. No classified kernel is constructed. -/
theorem outer_profile_qzero
    (hthree : Fintype.card A=3)
    (hc : ∀ p ∈ corners, p ∈ V ∧ onExterior D p)
    (hcount : bCount D V + qCount D V=4)
    (hq : qCount D V=0) :
    ((word D corners V hhit a ha hends).map Prod.snd).sum=4 ∧
    ((word D corners V hhit a ha hends).map (fun x => if x.1 then 1 else 0)).sum=corners.card ∧
    (∀ x ∈ word D corners V hhit a ha hends,
      x ∈ ([(true,0),(true,1),(true,2),(false,1),(false,2)] : List (Bool × Nat))) := by
  refine ⟨?_,word_corners D corners V hhit a ha hends hc,
    word_alphabet D corners V hhit a ha hends hthree⟩
  rw [word_branches D corners V hhit a ha hends]
  omega

/-- Interior raw vertices are ordinary degree-two vertices when q=0.
This statement is stronger than just the absence of a selected flat arm. -/
theorem interior_degree_qzero
    (hthree : Fintype.card A=3)
    (hrange : Set.range D.start = (V : Set Plane))
    (hq : qCount D V=0) (p : ↥V) (hp : ¬ onExterior D p.val) :
    degree D p.val=2 := by
  classical
  have hmem : p.val ∈ Set.range D.start := by rw [hrange]; exact p.property
  obtain ⟨d,hd⟩ := hmem
  have hlo := degree_ge_two D p.val d hd
  have hhi := degree_interior_le D p.val hp
  rw [hthree] at hhi
  by_contra hn
  have he : degree D p.val=3 := by omega
  let f : ↥V → Nat := fun j =>
    if ¬ onExterior D j.val ∧ degree D j.val=3 then 1 else 0
  have hle : f p ≤ ∑ j : ↥V, f j :=
    Finset.single_le_sum (f := f) (fun j _ => Nat.zero_le (f j)) (Finset.mem_univ p)
  have hsum : (∑ j : ↥V, f j) = qCount D V := by
    unfold qCount
    apply Finset.sum_congr rfl
    intro j _
    by_cases hj : ¬ onExterior D j.val ∧ degree D j.val=3 <;> simp [f,hj]
  have hpone : f p=1 := by simp [f,hp,he]
  rw [hpone,hsum,hq] at hle
  omega


/-- Both owners of an oriented block are preserved across every
suppressed vertex. The retention predicate is deliberately generic:
for exterior gaps it need not retain unbranched target corners. -/
theorem block_two_owners (R : Plane → Prop)
    (hdeg : ∀ d, ¬ R (D.start d) → degree D (D.start d)=2)
    {u w : Occurrence n s} {k : Nat} (h : Run D R u w k) :
    u.1=w.1 ∧ (D.twin u).1=(D.twin w).1 :=
  ⟨run_owner D R h,(run_owner D R (run_reverse D R hdeg h)).symm⟩

/-- Every prefix endpoint in a degree-two exterior gap has the same
piece owner on its opposite side. No full face or kernel isomorphism. -/
theorem exterior_gap_owner (R : Plane → Prop)
    (hdeg : ∀ d, ¬ R (D.start d) → degree D (D.start d)=2)
    {u w : Occurrence n s} {k : Nat} (h : Run D R u w k)
    (hu : u.1=none) :
    w.1=none ∧ (D.twin w).1=(D.twin u).1 ∧ (D.twin w).1≠none := by
  have hpair := block_two_owners D R hdeg h
  have hw := hpair.1.symm.trans hu
  refine ⟨hw,hpair.2.symm,?_⟩
  rw [← hw]
  exact D.twin_other w

/-- Retaining only branch points suffices for the gap owner lemma,
including the case of a target corner with zero internal ports. -/
theorem branch_gap_owner
    {u w : Occurrence n s} {k : Nat}
    (h : Run D (fun p => 3≤degree D p) u w k) (hu : u.1=none) :
    w.1=none ∧ (D.twin w).1=(D.twin u).1 ∧ (D.twin w).1≠none := by
  apply exterior_gap_owner D (fun p => 3≤degree D p) _ h hu
  intro d hd
  have hlo := degree_ge_two D (D.start d) d rfl
  change ¬ 3≤degree D (D.start d) at hd
  omega


/-- Every cell reached through a branch-free exterior run lies in the
same closed piece, including its endpoints. Corners of the target need
not be retained. The boundary inclusion uses the original raw witness. -/
theorem branch_gap_cell_subset
    (hb : ∀ i, frontier (Q i) = ⋃ j, ProblemStatement.edge (v i) j)
    (hex : ∀ i j t, t ∈ s i j ↔ 0 ≤ t ∧ t ≤ 1 ∧
      edgePoint (v i j) (v i (ProblemStatement.next j)) t ∈ V)
    (hclosed : ∀ i, i ≠ none → IsClosed (Q i))
    {u w : Occurrence n s} {k : Nat}
    (h : Run D (fun p => 3≤degree D p) u w k) (hu : u.1=none) :
    occurrenceSet v s w ⊆ Q (D.twin u).1 := by
  have ho := branch_gap_owner D h hu
  have hc := cell_boundary V hb hex (D.twin w)
  rw [D.twin_cell w,ho.2.1] at hc
  have hne : (D.twin u).1 ≠ none := by
    rw [← hu]
    exact D.twin_other u
  intro p hp
  have hf := hc hp
  rw [(hclosed _ hne).frontier_eq] at hf
  exact hf.1

/-- The two ends of a closed gap are contained in one non-exterior
region. In particular, a gap cannot join two forbidden target corners. -/
theorem branch_gap_endpoints
    (hb : ∀ i, frontier (Q i) = ⋃ j, ProblemStatement.edge (v i) j)
    (hex : ∀ i j t, t ∈ s i j ↔ 0 ≤ t ∧ t ≤ 1 ∧
      edgePoint (v i j) (v i (ProblemStatement.next j)) t ∈ V)
    (hclosed : ∀ i, i ≠ none → IsClosed (Q i))
    {u w : Occurrence n s} {k : Nat}
    (h : Run D (fun p => 3≤degree D p) u w k) (hu : u.1=none) :
    ∃ i : A, D.start u ∈ Q (some i) ∧ D.finish w ∈ Q (some i) := by
  have hne : (D.twin u).1 ≠ none := by
    rw [← hu]
    exact D.twin_other u
  have hstart := branch_gap_cell_subset D V hb hex hclosed
    (Run.single (D := D) (R := fun p => 3≤degree D p) u) hu
    (endpoint_membership D V hex u).1.1
  have hfinish := branch_gap_cell_subset D V hb hex hclosed h hu
    (endpoint_membership D V hex w).2.1
  cases he : (D.twin u).1 with
  | none => exact (hne he).elim
  | some i =>
    rw [he] at hstart hfinish
    exact ⟨i,hstart,hfinish⟩


/-- A two-cycle of the raw rotation exhausts its vertex if the raw
geometric rotation has one orbit there. This does not use a numbered
kernel, a rotation table, or a classification theorem. -/
theorem two_cycle_degree (a : Occurrence n s)
    (hrot : ∀ d, D.start d=D.start a → ∃ m : Nat,
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) a=d)
    (hcycle : D.rho (D.rho a)=a) :
    degree D (D.start a)=2 := by
  classical
  letI : Fintype (Occurrence n s) := Fintype.ofFinite _
  have horbit (m : Nat) :
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) a=a ∨
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) a=D.rho a := by
    induction m with
    | zero => exact Or.inl rfl
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      rcases ih with h|h
      · exact Or.inr (by rw [h])
      · exact Or.inl (by rw [h,hcycle])
  have hsplit (d : Occurrence n s) :
      (if D.start d=D.start a then (1:Nat) else 0) =
        (if d=a then 1 else 0)+(if d=D.rho a then 1 else 0) := by
    by_cases hs : D.start d=D.start a
    · obtain ⟨m,hm⟩ := hrot d hs
      rcases horbit m with h|h
      · have hd := hm.symm.trans h
        rw [hd]
        simp [Ne.symm (D.rho_ne a)]
      · have hd := hm.symm.trans h
        rw [hd]
        simp [D.rho_start,D.rho_ne a]
    · have hn : d≠a := fun h => hs (congrArg D.start h)
      have hn' : d≠D.rho a := fun h => hs ((congrArg D.start h).trans (D.rho_start a))
      simp [hs,hn,hn']
  unfold degree
  simp_rw [hsplit,Finset.sum_add_distrib]
  rw [Fintype.sum_ite_eq' a (fun _ => (1:Nat)),
    Fintype.sum_ite_eq' (D.rho a) (fun _ => (1:Nat))]

/-- At a genuine exterior branch, the two boundary edges have different
piece owners. Equality would close a two-cycle at the raw vertex. -/
theorem branch_changes_owner (u : Occurrence n s)
    (hrot : ∀ a d, D.start d=D.start a → ∃ m : Nat,
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) a=d)
    (hbranch : 3≤degree D (D.start (D.phi u))) :
    (D.twin u).1≠(D.twin (D.phi u)).1 := by
  intro he
  let w := D.twin u
  let z := D.phi u
  have hr : D.rho w=z := by
    change D.phi (D.twin (D.twin u))=D.phi u
    rw [D.twin_involutive]
  have hs : D.start z=D.start w := by rw [← hr,D.rho_start]
  have hrw : D.rho z=w := by
    apply same_start_owner D
    · rw [D.rho_start,hs]
    · exact he.symm
  have hc : D.rho (D.rho w)=w := by rw [hr,hrw]
  have hd := two_cycle_degree D w (hrot w) hc
  change 3≤degree D (D.start z) at hbranch
  rw [hs,hd] at hbranch
  omega


/-- Four successive gap owners among three pieces, with adjacent
owners unequal, force one of the two opposite gaps to share an owner.
No planar embedding or matching of cut arcs is involved. -/
theorem four_gaps_repeat (hthree : Fintype.card A=3) (a b c d : A)
    (hab : a≠b) (hbc : b≠c) (hcd : c≠d) (hda : d≠a) :
    a=c ∨ b=d := by
  classical
  by_contra hn
  have hac : a≠c := fun h => hn (Or.inl h)
  have hbd : b≠d := fun h => hn (Or.inr h)
  have hcard : ({a,b,c,d} : Finset A).card=4 := by
    simp [Finset.card_insert_of_not_mem,hab,hbc,hcd,hda.symm,hac,hbd]
  have hle := Finset.card_le_univ ({a,b,c,d} : Finset A)
  rw [hcard,hthree] at hle
  omega


/-- The owner of an exterior block is already determined by its first
raw dart. Both endpoints belong to this region; no gap list is needed. -/
theorem outer_interval_endpoints
    (hb : ∀ i, frontier (Q i) = ⋃ j, ProblemStatement.edge (v i) j)
    (hex : ∀ i j t, t ∈ s i j ↔ 0 ≤ t ∧ t ≤ 1 ∧
      edgePoint (v i j) (v i (ProblemStatement.next j)) t ∈ V)
    (hclosed : ∀ i, i ≠ none → IsClosed (Q i))
    (u : Retained D (keep D corners)) (hu : u.val.1=none) :
    (D.twin u.val).1 ≠ none ∧
    D.start u.val ∈ Q (D.twin u.val).1 ∧
    D.start (CellKernelFaces.next D (keep D corners) hhit u).val ∈
      Q (D.twin u.val).1 := by
  let w := intervalLast D (keep D corners) hhit u.val
  have hrun : Run D (keep D corners) u.val w
      (intervalSteps D (keep D corners) hhit u.val) :=
    (interval_spec D (keep D corners) hhit u.val).1
  have he := exterior_gap_owner D (keep D corners) (keep_degree_two D corners) hrun hu
  have hn : (D.twin u.val).1 ≠ none := by
    rw [← hu]
    exact D.twin_other u.val
  have hsub (d : Occurrence n s) (hd : (D.twin d).1=(D.twin u.val).1) :
      occurrenceSet v s d ⊆ Q (D.twin u.val).1 := by
    have hf := cell_boundary V hb hex (D.twin d)
    rw [D.twin_cell d,hd] at hf
    intro p hp
    have h := hf hp
    rw [(hclosed _ hn).frontier_eq] at h
    exact h.1
  refine ⟨hn,hsub u.val rfl (endpoint_membership D V hex u.val).1.1,?_⟩
  change D.start (kernelRho D (keep D corners)
    (kernelTwin D (keep D corners) hhit u)).val ∈ _
  rw [kernel_successor,D.phi_endpoint]
  exact hsub w he.2.1 (endpoint_membership D V hex w).2.1

/-- At an exterior word vertex, the owners of the adjacent intervals
agree exactly when there is no internal port. The raw rotation is
only used locally, not compared to any finite kernel. -/
theorem outer_interval_owner_eq_iff
    (hrot : ∀ x y, D.start x=D.start y → ∃ m : Nat,
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) x=y)
    (u : Retained D (keep D corners)) (hu : u.val.1=none) :
    let z := CellKernelFaces.next D (keep D corners) hhit u
    ((D.twin u.val).1=(D.twin z.val).1 ↔ ports D (D.start z.val)=0) := by
  dsimp only
  let w := intervalLast D (keep D corners) hhit u.val
  let z := CellKernelFaces.next D (keep D corners) hhit u
  change (D.twin u.val).1=(D.twin z.val).1 ↔ ports D (D.start z.val)=0
  have hrun : Run D (keep D corners) u.val w
      (intervalSteps D (keep D corners) hhit u.val) :=
    (interval_spec D (keep D corners) hhit u.val).1
  have he := exterior_gap_owner D (keep D corners) (keep_degree_two D corners) hrun hu
  have hz : z.val=D.phi w := kernel_successor D (keep D corners) hhit u
  have hzo : z.val.1=none := (next_owner D (keep D corners) hhit u).trans hu
  have hp := exterior_ports D _ z.val rfl hzo
  have hlo := degree_ge_two D (D.start z.val) z.val rfl
  constructor
  · intro h
    by_contra hn
    have hb : 3≤degree D (D.start (D.phi w)) := by rw [← hz]; omega
    exact branch_changes_owner D w (fun x y h => hrot x y h.symm) hb (he.2.1.trans (h.trans (by rw [hz])))
  · intro h
    have hd : degree D (D.start (D.phi w))=2 := by rw [← hz]; omega
    have hr := CellKernelRetained.reverse_step D w (D.phi w) rfl hd
    have ho : (D.twin (D.phi w)).1=(D.twin w).1 := by
      have hh := congrArg Sigma.fst hr
      exact hh
    rw [hz,ho,he.2.1]


/-- A degree-four exterior vertex is incident to all four regions.
The owner map on its raw vertex fiber is injective and has equal finite
cardinality, so there is no need to inspect the local rotation order. -/
theorem degree_four_all_owners (hthree : Fintype.card A=3)
    (p : Plane) (hd : degree D p=4) (i : Option A) :
    ∃ d : Occurrence n s, D.start d=p ∧ d.1=i := by
  classical
  let B := {d : Occurrence n s // D.start d=p}
  letI : Fintype B := Fintype.ofFinite _
  let f : B → Option A := fun d => d.val.1
  have hinj : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    exact same_start_owner D x.val y.val (x.property.trans y.property.symm) h
  have hc : Fintype.card B=Fintype.card (Option A) := by
    rw [← Nat.card_eq_fintype_card]
    change Nat.card {d : Occurrence n s // D.start d=p} = _
    rw [← degree_eq_card D p,hd,Fintype.card_option,hthree]
  obtain ⟨d,hd'⟩ := ((Fintype.bijective_iff_injective_and_card f).mpr ⟨hinj,hc⟩).2 i
  exact ⟨d.val,d.property,hd'⟩

/-- A double port at an exterior point makes it incident to every
piece. The converse does not require any kernel-face certificate. -/
theorem double_port_all_owners (hthree : Fintype.card A=3)
    (u : Occurrence n s) (hu : u.1=none)
    (hp : ports D (D.start u)=2) (i : A) :
    ∃ d : Occurrence n s, D.start d=D.start u ∧ d.1=some i := by
  have he := exterior_ports D _ u rfl hu
  exact degree_four_all_owners D hthree _ (by omega) (some i)

local notation "M" => Finset.card (faceSet D (keep D corners) none)

/-- Incoming interval owner in the positive exterior word order.
The interval itself is read in the exterior-face (negative) direction. -/
def wordIncomingOwner (j : Fin M) : Option A :=
  (D.twin (reverseFaceOrder D (keep D corners) hhit (keep_degree_two D corners)
    none a ha j).val.val).1

/-- Actual point at a word index. -/
def wordPoint (j : Fin M) : Plane :=
  (wordOrder D corners V hhit a ha hends j).val.val

theorem word_edge_owners
    (hb : ∀ i, frontier (Q i) = ⋃ j, ProblemStatement.edge (v i) j)
    (hex : ∀ i j t, t ∈ s i j ↔ 0 ≤ t ∧ t ≤ 1 ∧
      edgePoint (v i j) (v i (ProblemStatement.next j)) t ∈ V)
    (hclosed : ∀ i, i ≠ none → IsClosed (Q i))
    (hrot : ∀ x y, D.start x=D.start y → ∃ m : Nat,
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) x=y)
    (j : Fin M) :
    let k : Fin M := ⟨(j.val+1)%M,Nat.mod_lt _
      (Finset.card_pos.mpr ⟨a,(mem_faceSet D (keep D corners) none a).mpr ha⟩)⟩
    wordIncomingOwner D corners hhit a ha k ≠ none ∧
    wordPoint D corners V hhit a ha hends j ∈ Q (wordIncomingOwner D corners hhit a ha k) ∧
    wordPoint D corners V hhit a ha hends k ∈ Q (wordIncomingOwner D corners hhit a ha k) ∧
    (wordIncomingOwner D corners hhit a ha k = wordIncomingOwner D corners hhit a ha j ↔
      ports D (wordPoint D corners V hhit a ha hends j)=0) := by
  dsimp only
  let k : Fin M := ⟨(j.val+1)%M,Nat.mod_lt _
    (Finset.card_pos.mpr ⟨a,(mem_faceSet D (keep D corners) none a).mpr ha⟩)⟩
  let e := reverseFaceOrder D (keep D corners) hhit (keep_degree_two D corners) none a ha
  have he : CellKernelFaces.next D (keep D corners) hhit (e k).val=(e j).val :=
    reverseFaceOrder_step D (keep D corners) hhit (keep_degree_two D corners) none a ha j
  have hk : (e k).val.val.1=none :=
    (mem_faceSet D (keep D corners) none (e k).val).mp (e k).property
  have hc := outer_interval_endpoints D corners V hhit hb hex hclosed (e k).val hk
  have ho := outer_interval_owner_eq_iff D corners hhit hrot (e k).val hk
  dsimp only at ho
  rw [he] at hc ho
  change (D.twin (e k).val.val).1 ≠ none ∧
    D.start (e j).val.val ∈ Q (D.twin (e k).val.val).1 ∧
    D.start (e k).val.val ∈ Q (D.twin (e k).val.val).1 ∧
    ((D.twin (e k).val.val).1=(D.twin (e j).val.val).1 ↔
      ports D (D.start (e j).val.val)=0)
  exact ⟨hc.1,hc.2.2,hc.2.1,ho⟩

end
end PolygonDissection.CellKernelDirectProfile
