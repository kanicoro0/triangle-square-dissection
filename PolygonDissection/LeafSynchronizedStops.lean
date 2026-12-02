import PolygonDissection.LeafLocalStops

/-! Flat-free (more generally synchronized-stop) specialization.
The retained predicate is AUGMENTED by genuine ordinary bends;
it is not the old topological kernel predicate which suppresses
all ordinary points. No new face permutation or block selection. -/
namespace PolygonDissection.LeafSynchronizedStops
open ProblemStatement LeafRigidCorners LeafCornerOccurrences LeafTrueRuns
open CellOwnerWitness CellFaceOrder DirectedCells CellKernelCount
open CellKernelIntervals CellKernelRetained CellEdgeGraph
noncomputable section

variable {I : Type*} [Fintype I] {n : I → ℕ}
  {v : ∀ i, Fin (n i) → Plane} {s : ∀ i, Fin (n i) → Finset ℝ}
  {Q : I → Set Plane} (D : Data n v s Q)

section LocalStops

variable (K : Plane → Prop)
variable (hhit : ∀ i, ∃ a : FaceCell (s i), K (D.start ⟨i,a⟩))
variable (hdeg : ∀ d, ¬ K (D.start d) → degree D (D.start d) = 2)

include hdeg in
/-- On any augmented retained interval whose four owner-specific
endpoint stops are true, the two actual true edges have reversed
endpoints. No assumption on stops elsewhere is needed. This is
the only geometric endpoint identity needed to cancel an omitted
internal pair in LeafSelectedParity. -/
theorem local_four_stops (a : Retained D K)
    (hkeep : ∀ d : Occurrence n s,
      (d.1 = a.val.1 ∨ d.1 = (kernelTwin D K hhit a).val.1) →
      trueCorner (Q d.1) (D.start d) → K (D.start d))
    (ha : trueCorner (Q a.val.1) (D.start a.val))
    (ha' : trueCorner (Q a.val.1) (D.finish (intervalLast D K hhit a.val)))
    (hb : trueCorner (Q (kernelTwin D K hhit a).val.1)
      (D.start (kernelTwin D K hhit a).val))
    (hb' : trueCorner (Q (kernelTwin D K hhit a).val.1)
      (D.finish (intervalLast D K hhit (kernelTwin D K hhit a).val))) :
    let x : Corner D := ⟨a.val,ha⟩
    let y : Corner D := ⟨(kernelTwin D K hhit a).val,hb⟩
    D.start x.val = D.start (nextTrue D y).val ∧
      D.start (nextTrue D x).val = D.start y.val := by
  let b := kernelTwin D K hhit a
  let x : Corner D := ⟨a.val,ha⟩
  let y : Corner D := ⟨b.val,hb⟩
  have hx := retained_is_true D K hhit a
    (fun d hd => hkeep d (Or.inl hd)) ha ha'
  have hy := retained_is_true D K hhit b
    (fun d hd => hkeep d (Or.inr hd)) hb hb'
  change D.start x.val = D.start (nextTrue D y).val ∧
    D.start (nextTrue D x).val = D.start y.val
  constructor
  · rw [nextTrue_point]
    change D.start a.val = D.finish (trueLast D y)
    rw [hy]
    have h := congrArg (fun d : Retained D K => D.start d.val)
      (kernelTwin_involutive D K hhit hdeg a)
    change D.start (D.twin (intervalLast D K hhit b.val)) = D.start a.val at h
    rw [twin_start] at h
    exact h.symm
  · rw [nextTrue_point]
    change D.finish (trueLast D x) = D.start (D.twin (intervalLast D K hhit a.val))
    rw [hx,twin_start]

end LocalStops

section Unselected

variable (K : Plane → Prop) (real : I → Prop)
variable (hit : Occurrence n s → Prop)
variable (hhit : ∀ i, ∃ a : FaceCell (s i), K (D.start ⟨i,a⟩))
variable (hdeg : ∀ d, ¬ K (D.start d) → degree D (D.start d) = 2)

/- These are local properties of the actual selected raw cells:
keep every real true corner, select every exterior cell, select
both orientations of each interval, and select both arms of a
flat pass through K. Flat pass preserves hit everywhere, including
ordinary points outside K. None is a global leaf classification. -/
structure LocalSelection : Prop where
  keep : ∀ d, real d.1 → trueCorner (Q d.1) (D.start d) → K (D.start d)
  exterior : ∀ d, ¬ real d.1 → hit d
  twin : ∀ d, hit (D.twin d) ↔ hit d
  flat : ∀ d, real d.1 → ¬ trueCorner (Q d.1) (D.finish d) →
    (hit (D.phi d) ↔ hit d)
  pass : ∀ d, real d.1 → K (D.start d) →
    ¬ trueCorner (Q d.1) (D.start d) → hit d

variable (H : LocalSelection D K real hit)

include H in
theorem unhit_start_true (d : Occurrence n s)
    (h : ¬ hit d) (hk : K (D.start d)) :
    trueCorner (Q d.1) (D.start d) := by
  classical
  have hr : real d.1 := Classical.byContradiction (fun hn => h (H.exterior d hn))
  exact Classical.byContradiction (fun hn => h (H.pass d hr hk hn))

include H in
theorem unhit_finish_true (d : Occurrence n s)
    (h : ¬ hit d) (hk : K (D.finish d)) :
    trueCorner (Q d.1) (D.finish d) := by
  classical
  have hr : real d.1 := Classical.byContradiction (fun hn => h (H.exterior d hn))
  by_contra hn
  have h' : ¬ hit (D.phi d) := fun hh => h ((H.flat d hr hn).mp hh)
  apply hn
  rw [← D.phi_endpoint d]
  exact unhit_start_true D K real hit H (D.phi d) h'
    (by rwa [D.phi_endpoint])

include H in
/-- An omitted true run cannot cross any retained vertex: a flat
pass through such a point would be selected. This is proved on the
same original Run, not by selecting a different kernel interval. -/
theorem unhit_run {a l : Occurrence n s} {m : ℕ} (i : I)
    (h : Run D (trueCorner (Q i)) a l m)
    (ho : a.1 = i) (hno : ¬ hit a) :
    Run D K a l m ∧ ¬ hit l := by
  induction h with
  | single a => exact ⟨Run.single a,hno⟩
  | @step a l m hmid tail ih =>
    have hr : real a.1 := Classical.byContradiction (fun hn => hno (H.exterior a hn))
    have hf : ¬ trueCorner (Q a.1) (D.finish a) := by rwa [ho]
    have hnext : ¬ hit (D.phi a) := fun hh => hno ((H.flat a hr hf).mp hh)
    have hk : ¬ K (D.finish a) := fun hh =>
      hf (unhit_finish_true D K real hit H a hno hh)
    obtain ⟨ht,hn⟩ := ih ho hnext
    exact ⟨Run.step hk ht,hn⟩

include H hhit hdeg in
/-- Every omitted real true edge has an omitted full reversed
mate. Both have exactly the same retained interval, with opposite
orientation. No selected edge is required to be a leaf. -/
theorem omitted_reverse (a : Corner D) (ha : ¬ hit a.val) :
    ∃ b : Corner D, ¬ hit b.val ∧ real b.val.1 ∧
      D.start a.val = D.start (nextTrue D b).val ∧
      D.start (nextTrue D a).val = D.start b.val := by
  classical
  have hra : real a.val.1 := Classical.byContradiction
    (fun hn => ha (H.exterior a.val hn))
  let x : Retained D K := ⟨a.val,H.keep a.val hra a.property⟩
  obtain ⟨hr,hn⟩ := unhit_run D K real hit H a.val.1
    (trueRun_spec D a).1 rfl ha
  have hf : K (D.finish (trueLast D a)) := by
    let l := trueLast D a
    have ho := run_owner D _ (trueRun_spec D a).1
    have hreal : real l.1 := ho ▸ hra
    rw [← D.phi_endpoint l]
    apply H.keep (D.phi l) hreal
    rw [D.phi_endpoint]
    change trueCorner (Q (trueLast D a).1) _
    rw [← ho]
    exact (trueRun_spec D a).2
  have he : trueLast D a = intervalLast D K hhit x.val :=
    (interval_unique D K hr hf (interval_spec D K hhit x.val).1
      (interval_spec D K hhit x.val).2).1
  let y := kernelTwin D K hhit x
  have hy : ¬ hit y.val := by
    change ¬ hit (D.twin (intervalLast D K hhit x.val))
    rw [← he,H.twin]
    exact hn
  have hry : real y.val.1 := Classical.byContradiction
    (fun hn => hy (H.exterior y.val hn))
  have hyt : trueCorner (Q y.val.1) (D.start y.val) :=
    unhit_start_true D K real hit H y.val hy y.property
  let b : Corner D := ⟨y.val,hyt⟩
  have ht := kernelTwin_involutive D K hhit hdeg x
  have hl : D.twin (intervalLast D K hhit y.val) = x.val :=
    congrArg Subtype.val ht
  have hlast : intervalLast D K hhit y.val = D.twin x.val := by
    have h := congrArg D.twin hl
    rw [D.twin_involutive] at h
    exact h
  have hno : ¬ hit (intervalLast D K hhit y.val) := by
    rw [hlast,H.twin]
    exact ha
  have hfin := unhit_finish_true D K real hit H _ hno
    (interval_spec D K hhit y.val).2
  have hoy := run_owner D K (interval_spec D K hhit y.val).1
  have hbfin : trueCorner (Q y.val.1) (D.finish (intervalLast D K hhit y.val)) :=
    hoy.symm ▸ hfin
  have hb := retained_is_true D K hhit y
    (fun d hd => H.keep d (hd.symm ▸ hry)) hyt hbfin
  refine ⟨b,hy,hry,?_,?_⟩
  · rw [nextTrue_point]
    change D.start a.val = D.finish (trueLast D b)
    rw [hb,hlast,twin_finish]
  · rw [nextTrue_point,he]
    change D.finish (intervalLast D K hhit x.val) =
      D.start (D.twin (intervalLast D K hhit x.val))
    rw [twin_start]

end Unselected

section RealOwners
variable (real : I → Prop) (K : Plane → Prop)
variable (hagree : ∀ d : Occurrence n s, real d.1 →
  (K (D.start d) ↔ trueCorner (Q d.1) (D.start d)))
variable (hhit : ∀ i, ∃ a : FaceCell (s i), K (D.start ⟨i,a⟩))
variable (hdeg : ∀ d, ¬ K (D.start d) → degree D (D.start d) = 2)

include hagree in
theorem finish_agrees (d : Occurrence n s) (hr : real d.1) :
    K (D.finish d) ↔ trueCorner (Q d.1) (D.finish d) := by
  rw [← D.phi_endpoint d]
  exact hagree (D.phi d) hr

abbrev RealCorner := {a : Corner D // real a.val.1}
abbrev RealRetained := {a : Retained D K // real a.val.1}

/-- One true corner and its augmented retained dart have exactly
the same raw individual; neither orientation nor owner changes. -/
def toRetained (a : RealCorner D real) : RealRetained D real K :=
  ⟨⟨a.val.val,(hagree _ a.property).mpr a.val.property⟩,a.property⟩

def toCorner (a : RealRetained D real K) : RealCorner D real :=
  ⟨⟨a.val.val,(hagree _ a.property).mp a.val.property⟩,a.property⟩

def realEquiv : RealCorner D real ≃ RealRetained D real K where
  toFun := toRetained D real K hagree
  invFun := toCorner D real K hagree
  left_inv a := Subtype.ext (Subtype.ext rfl)
  right_inv a := Subtype.ext (Subtype.ext rfl)

include hagree in
theorem true_interval (a : RealCorner D real) :
    Run D K a.val.val (trueLast D a.val) (trueSteps D a.val) ∧
      K (D.finish (trueLast D a.val)) := by
  have ho := run_owner D _ (trueRun_spec D a.val).1
  refine ⟨?_,?_⟩
  · apply run_change D (trueCorner (Q a.val.val.1)) K a.val.val.1
      _ (trueRun_spec D a.val).1 rfl
    intro d hd hk
    have hr : real d.1 := hd.symm ▸ a.property
    have ht := (finish_agrees D real K hagree d hr).mp hk
    rwa [hd] at ht
  · have hr : real (trueLast D a.val).1 := ho ▸ a.property
    apply (finish_agrees D real K hagree _ hr).mpr
    rw [← ho]
    exact (trueRun_spec D a.val).2

include hagree hhit in
theorem trueLast_eq_intervalLast (a : RealCorner D real) :
    trueLast D a.val = intervalLast D K hhit a.val.val := by
  have h := true_interval D real K hagree a
  exact (interval_unique D K h.1 h.2
    (interval_spec D K hhit a.val.val).1
    (interval_spec D K hhit a.val.val).2).1

include hagree hhit in
theorem trueSteps_eq_intervalSteps (a : RealCorner D real) :
    trueSteps D a.val = intervalSteps D K hhit a.val.val := by
  have h := true_interval D real K hagree a
  exact (interval_unique D K h.1 h.2
    (interval_spec D K hhit a.val.val).1
    (interval_spec D K hhit a.val.val).2).2

def oppositeRetained (a : RealCorner D real) : Retained D K :=
  kernelTwin D K hhit (toRetained D real K hagree a).val

include hagree hhit hdeg in
/-- If the reverse retained block is also real, its actual true
edge has precisely the reversed endpoints. This is an application
of the existing kernelTwin involution, not a new opposite matcher. -/
theorem opposite_real_ends (a : RealCorner D real)
    (hr : real (oppositeRetained D real K hagree hhit a).val.1) :
    ∃ b : RealCorner D real,
      D.start a.val.val = D.start (nextTrue D b.val).val ∧
      D.start (nextTrue D a.val).val = D.start b.val.val := by
  let z := oppositeRetained D real K hagree hhit a
  let b := toCorner D real K hagree ⟨z,hr⟩
  have h1 : b.val.val = D.twin (trueLast D a.val) := by
    change D.twin (intervalLast D K hhit a.val.val) = _
    rw [trueLast_eq_intervalLast D real K hagree hhit a]
  have ht := kernelTwin_involutive D K hhit hdeg
    (toRetained D real K hagree a).val
  have h2 : D.twin (trueLast D b.val) = a.val.val := by
    rw [trueLast_eq_intervalLast D real K hagree hhit b]
    exact congrArg Subtype.val ht
  refine ⟨b,?_,?_⟩
  · rw [nextTrue_point]
    have hh := congrArg (D.twin) h2
    rw [D.twin_involutive] at hh
    rw [hh,twin_finish]
  · rw [nextTrue_point,h1,twin_start]

/-- The reverse-retained correspondence between real blocks which
meet a nonreal block and nonreal retained darts meeting a real
block is already bijective. This is the exterior leaf indexing
when nonreal=none. No whole-edge congruence or path-order search. -/
abbrev OutReal := {a : RealCorner D real //
  ¬ real (oppositeRetained D real K hagree hhit a).val.1}
abbrev OutOther := {d : Retained D K //
  ¬ real d.val.1 ∧ real (kernelTwin D K hhit d).val.1}

def exteriorEquiv : OutReal D real K hagree hhit ≃
    OutOther D real K hhit where
  toFun a := ⟨oppositeRetained D real K hagree hhit a.val,
    a.property,by
      unfold oppositeRetained
      rw [kernelTwin_involutive D K hhit hdeg]
      exact a.val.property⟩
  invFun d :=
    ⟨toCorner D real K hagree
      ⟨kernelTwin D K hhit d.val,d.property.2⟩,by
      unfold oppositeRetained
      change ¬ real (kernelTwin D K hhit
        (kernelTwin D K hhit d.val)).val.1
      rw [kernelTwin_involutive D K hhit hdeg]
      exact d.property.1⟩
  left_inv a := by
    apply Subtype.ext
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun z : Retained D K => z.val)
      (kernelTwin_involutive D K hhit hdeg
        (toRetained D real K hagree a.val).val)
  right_inv d := by
    apply Subtype.ext
    exact kernelTwin_involutive D K hhit hdeg d.val

end RealOwners
end
end PolygonDissection.LeafSynchronizedStops
