import PolygonDissection.LeafProjectedFaceBalance

/-! Cancel both orientations after suppressing common degree-two vertices.
Only a flat stop on the retained boundary can contribute a defect. -/
namespace PolygonDissection.LeafProjectedArea

open ProblemStatement OrientedArea LeafRawPlacement LeafRigidCorners CellOwnerWitness
open LeafCornerOccurrences LeafTrueRuns CellProjectedAreaReadout CellKernelIntervals CellKernelCount
open CellFaceOrder CellBoundaryTrueReadout
open scoped BigOperators Classical
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane}
variable (w : Raw Q)
local notation "D" => w.data
local notation "R" => (fun i => trueCorner (Q i))
local notation "F" => firstFinish D R (true_owner_hits w)

private theorem finish_on_run {i : Option A} {a l : Occurrence w.n w.s} {k : ℕ}
    (hr : Run D (R i) a l k) (ho : a.1 = i) : F a = F l := by
  induction hr with
  | single => rfl
  | @step a l k hn _ ih =>
    apply (finish_of_skip D R (true_owner_hits w) a ?_).trans (ih ho)
    change ¬ trueCorner (Q a.1) (w.data.start (w.data.phi a))
    rwa [w.data.phi_endpoint,ho]

variable (keep : Plane → Prop)
variable (hits : ∀ i, ∃ a : FaceCell (w.s i), keep (w.data.start ⟨i,a⟩))
local notation "H" => Retained D keep
local notation "N" => CellKernelFaces.next D keep hits
local notation "L" => intervalLast D keep hits


variable {E : Type*} [Field E] (p : Plane → Point E)

private theorem retained_zero (deg : ∀ d, ¬ keep (w.data.start d) → degree D (w.data.start d) = 2) [Fintype H] :
    (∑ a : H, wedge (p (w.data.start a.val)) (p (w.data.start (N a).val))) = 0 := by
  simp_rw [next_point D keep hits]
  apply Finset.sum_involution (fun a _ => kernelTwin D keep hits a)
  · intro a _
    obtain ⟨h,g⟩ := CellBoundaryChain.reverse_endpoints D keep hits deg a
    rw [h,g,wedge_swap (p (w.data.finish (L a.val)))]; simp
  · intro a _ _ h
    exact kernelTwin_other D keep hits a (congrArg (fun x : H => x.val.1) h)
  · intros; exact Finset.mem_univ _
  · intro a _; exact kernelTwin_involutive D keep hits deg a

theorem retained_stop_sum_zero (covers : ∀ d : Occurrence w.n w.s, R d.1 (w.data.start d) → keep (w.data.start d)) (deg : ∀ d, ¬ keep (w.data.start d) → degree D (w.data.start d) = 2) [Fintype H]
    (hcol : ∀ a : H, ¬ R (N a).val.1 (w.data.start (N a).val) →
      wedge (delta (p (w.data.start (N a).val)) (p (w.data.start a.val)))
        (delta (p (F a.val)) (p (w.data.start a.val))) = 0) :
    (∑ a : H, if R a.val.1 (w.data.start a.val) then
      wedge (p (w.data.start a.val)) (p (F a.val)) else 0) = 0 := by
  classical
  let st (a : H) := decide (R a.val.1 (w.data.start a.val))
  have hl (a : H) : F a.val = F (L a.val) :=
    finish_on_run w (LeafSynchronizedStops.retained_true_run D keep hits a
      (fun d _ ht => covers d ht)) rfl
  have he := AreaSuccessorPrune.wedge_prune (facePerm D keep hits deg) st
    (fun a => p (w.data.start a.val)) (fun a => p (F a.val)) (by
      intro a ha
      change st (N a) = true at ha
      have ht := of_decide_eq_true ha
      change R (N a).val.1 (w.data.start (N a).val) at ht
      change p (F a.val) = p (w.data.start (N a).val)
      rw [next_raw D keep hits a] at ht ⊢
      exact congrArg p ((hl a).trans (finish_of_stop D R (true_owner_hits w) _ ht))) (by
      intro a ha
      change st (N a) = false at ha
      have ht := of_decide_eq_false ha
      change ¬ R (N a).val.1 (w.data.start (N a).val) at ht
      change p (F a.val) = p (F (N a).val)
      rw [next_raw D keep hits a] at ht ⊢
      exact congrArg p ((hl a).trans (finish_of_skip D R (true_owner_hits w) _ ht))) (by
      intro a ha
      exact hcol a (of_decide_eq_false ha))
  simpa only [st,perm_apply,retained_zero w keep hits p deg,decide_eq_true_eq] using he.symm


/-- Every actual true corner has exactly one retained occurrence. -/
theorem retained_face_balance (K : Subfield ℝ) (ℓ : ℝ →ₗ[K] K)
    (covers : ∀ d : Occurrence w.n w.s, R d.1 (w.data.start d) → keep (w.data.start d))
    (deg : ∀ d, ¬ keep (w.data.start d) → degree D (w.data.start d) = 2)
    (hcol : ∀ a : H, ¬ R (N a).val.1 (w.data.start (N a).val) →
      wedge (delta (project K ℓ (w.data.start (N a).val)) (project K ℓ (w.data.start a.val)))
        (delta (project K ℓ (F a.val)) (project K ℓ (w.data.start a.val))) = 0) :
    faceValue w K ℓ none + ∑ i, faceValue w K ℓ (some i) = 0 := by
  classical
  let good (a : H) := R a.val.1 (w.data.start a.val)
  let raw (a : H) := wedge (project K ℓ (w.data.start a.val)) (project K ℓ (F a.val))
  let value (a : Corner D) := wedge (project K ℓ (w.data.start a.val))
    (project K ℓ (w.data.start (nextTrue D a).val))
  let e : Subtype good ≃ Corner D :=
    ⟨fun x => ⟨x.val.val,x.property⟩, fun x => ⟨⟨x.val,covers x.val x.property⟩,x.property⟩,
      fun _ => rfl, fun _ => rfl⟩
  rw [← Fintype.sum_option]
  change (∑ i, ∑ d : FaceStops w i, value d.val) = 0
  rw [Fintype.sum_fiberwise (fun a : Corner D => a.val.1) value,← Equiv.sum_comp e value]
  have hv (a : Subtype good) : value (e a) = raw a.val := by
    have he := finish_at_true_corner D R (true_owner_hits w) (e a) rfl
    exact congrArg (fun q => wedge (project K ℓ (w.data.start a.val.val)) (project K ℓ q)) he.symm
  simp_rw [hv]
  rw [← Finset.sum_subtype (Finset.univ.filter good) (fun x => by simp [good]) raw, Finset.sum_filter]
  exact retained_stop_sum_zero w keep hits (project K ℓ) covers deg hcol

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.retained_face_balance
