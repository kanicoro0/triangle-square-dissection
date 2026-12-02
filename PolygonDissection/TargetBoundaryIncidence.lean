import PolygonDissection.CellKernelFaces
import PolygonDissection.TargetSideSupport

/-! The two endpoints of a retained exterior interval lie on the
same real piece. This supplies the metric obstruction to two
consecutive triangle corners. -/
namespace PolygonDissection.TargetBoundaryIncidence

open Set ProblemStatement CellOwnerWitness CellFaceOrder DirectedCells
open CellIncidence CellKernelIntervals CellKernelCount CellEdgeGraph
noncomputable section

variable {A : Type*} [Fintype A] {n : Option A → ℕ}
  {v : ∀ i, Fin (n i) → Plane} {s : ∀ i, Fin (n i) → Finset ℝ}
  {Q : Option A → Set Plane}
variable (D : Data n v s Q) (R : Plane → Prop)
variable (hit : ∀ i, ∃ b : FaceCell (s i), R (D.start ⟨i,b⟩))
variable (hdeg : ∀ d, ¬ R (D.start d) → degree D (D.start d) = 2)

include hdeg in
theorem exterior_endpoints_in_piece
    (hp : ∀ d, D.start d ∈ Q d.1) (hq : ∀ d, D.finish d ∈ Q d.1)
    (a : Retained D R) (ha : a.val.1 = none) :
    ∃ i : A, D.start a.val ∈ Q (some i) ∧
      D.finish (intervalLast D R hit a.val) ∈ Q (some i) := by
  let l := intervalLast D R hit a.val
  have hr := run_reverse D R hdeg (interval_spec D R hit a.val).1
  have ho : (D.twin l).1 = (D.twin a.val).1 := run_owner D R hr
  have hn := kernelTwin_other D R hit a
  change (D.twin l).1 ≠ a.val.1 at hn
  rw [ha] at hn
  obtain ⟨i, hi⟩ := Option.ne_none_iff_exists'.mp hn
  refine ⟨i, ?_, ?_⟩
  · have h := hq (D.twin a.val)
    rwa [twin_finish, ← ho, hi] at h
  · have h := hp (D.twin l)
    rwa [twin_start, hi] at h

include hdeg in
theorem exterior_distinct_triangle_corners
    (hp : ∀ d, D.start d ∈ Q d.1) (hq : ∀ d, D.finish d ∈ Q d.1)
    (f : A → RigidMotion) (hfit : ∀ i, (f i).toEquiv '' Q (some i) ⊆ square 1)
    (a : Retained D R) (ha : a.val.1 = none)
    {i j : Fin 3} (hij : i ≠ j)
    (hstart : D.start a.val = TargetCornerOwnership.corner unitAreaSide i)
    (hfinish : D.finish (intervalLast D R hit a.val) =
      TargetCornerOwnership.corner unitAreaSide j) : False := by
  obtain ⟨p, hx, hy⟩ := exterior_endpoints_in_piece D R hit hdeg hp hq a ha
  rw [hstart] at hx
  rw [hfinish] at hy
  exact TargetCornerOwnership.distinct_corners_not_same_piece _
    TargetCornerOwnership.normalized_side_sq_gt_two _ (f p) (hfit p) i j hij hx hy

include hdeg in
theorem next_ne_of_same_owner
    (a b : Retained D R) (ho : a.val.1 = b.val.1) (hab : a ≠ b) :
    CellKernelFaces.next D R hit a ≠ a := by
  intro h
  obtain ⟨k, hk⟩ := (CellKernelFaces.reaches_iff_owner D R hit hdeg a b).mpr ho
  have hfix (n : ℕ) : ((CellKernelFaces.next D R hit)^[n]) a = a := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', ih, h]
  exact hab ((hfix k).symm.trans hk)

include hdeg in
/-- In a balanced exterior cycle, excluding adjacent corners
already forces local alternation. Side-by-side incidence and
the exterior order need no geometric enumeration. -/
theorem exterior_alternates_of_balanced [Fintype (Retained D R)] [DecidableEq A]
    (isCorner : Plane → Prop) [DecidablePred isCorner]
    (hcount :
      (Finset.univ.filter (fun a : Retained D R =>
        a.val.1 = none ∧ isCorner (D.start a.val))).card =
      (Finset.univ.filter (fun a : Retained D R =>
        a.val.1 = none ∧ ¬ isCorner (D.start a.val))).card)
    (hno : ∀ a : Retained D R, a.val.1 = none → isCorner (D.start a.val) →
      ¬ isCorner (D.start (CellKernelFaces.next D R hit a).val))
    (a : Retained D R) (ha : a.val.1 = none) :
    (isCorner (D.start a.val) ∧ ¬ isCorner (D.start (CellKernelFaces.next D R hit a).val)) ∨
      (¬ isCorner (D.start a.val) ∧ isCorner (D.start (CellKernelFaces.next D R hit a).val)) := by
  classical
  let N := CellKernelFaces.next D R hit
  let C := Finset.univ.filter (fun a : Retained D R => a.val.1 = none ∧ isCorner (D.start a.val))
  let B := Finset.univ.filter (fun a : Retained D R => a.val.1 = none ∧ ¬ isCorner (D.start a.val))
  have hinj := (CellKernelFaces.next_bijective D R hit hdeg).injective
  have hs : C.image N ⊆ B := by
    intro b hb
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hb
    have hx' := (Finset.mem_filter.mp hx).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (CellKernelFaces.next_owner D R hit x).trans hx'.1,
      hno x hx'.1 hx'.2⟩
  have he : C.image N = B := Finset.eq_of_subset_of_card_le hs (by
    rw [Finset.card_image_of_injective _ hinj]
    exact hcount.ge)
  by_cases hc : isCorner (D.start a.val)
  · exact Or.inl ⟨hc, hno a ha hc⟩
  · right
    refine ⟨hc, ?_⟩
    by_cases hb : isCorner (D.start (N a).val)
    · exact hb
    exfalso
    have hb' : N a ∈ B := Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      (CellKernelFaces.next_owner D R hit a).trans ha, hb⟩
    rw [← he] at hb'
    obtain ⟨x, hx, hxa⟩ := Finset.mem_image.mp hb'
    have hx' := (Finset.mem_filter.mp hx).2.2
    exact hc ((hinj hxa) ▸ hx')

include hdeg in
theorem triangle_exterior_alternation [Fintype (Retained D R)] [DecidableEq A]
    (hp : ∀ d, D.start d ∈ Q d.1) (hq : ∀ d, D.finish d ∈ Q d.1)
    (f : A → RigidMotion) (hfit : ∀ i, (f i).toEquiv '' Q (some i) ⊆ square 1)
    (corner : Plane → Prop) [DecidablePred corner]
    (hcorner : ∀ p, corner p → ∃ i : Fin 3, p = TargetCornerOwnership.corner unitAreaSide i)
    (hcount :
      (Finset.univ.filter (fun a : Retained D R =>
        a.val.1 = none ∧ corner (D.start a.val))).card =
      (Finset.univ.filter (fun a : Retained D R =>
        a.val.1 = none ∧ ¬ corner (D.start a.val))).card)
    (a : Retained D R) (ha : a.val.1 = none) :
    (corner (D.start a.val) ∧ ¬ corner (D.finish (intervalLast D R hit a.val))) ∨
      (¬ corner (D.start a.val) ∧ corner (D.finish (intervalLast D R hit a.val))) := by
  have hfinish (x : Retained D R) : D.start (CellKernelFaces.next D R hit x).val =
      D.finish (intervalLast D R hit x.val) := by
    rw [CellKernelFaces.next, kernel_successor D R hit x, D.phi_endpoint]
  rw [← hfinish]
  refine exterior_alternates_of_balanced D R hit hdeg corner hcount ?_ a ha
  intro x hx hc hd
  obtain ⟨i, hi⟩ := hcorner _ hc
  obtain ⟨j, hj⟩ := hcorner _ hd
  have hn : i ≠ j := by
    intro he
    have hpos : 0 < (Finset.univ.filter (fun a : Retained D R =>
        a.val.1 = none ∧ corner (D.start a.val))).card :=
      Finset.card_pos.mpr ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx, hc⟩⟩
    rw [hcount] at hpos
    obtain ⟨y, hy⟩ := Finset.card_pos.mp hpos
    have hy' := (Finset.mem_filter.mp hy).2
    have hxy : x ≠ y := fun hh => hy'.2 (hh ▸ hc)
    apply next_ne_of_same_owner D R hit hdeg x y (hx.trans hy'.1.symm) hxy
    apply CellKernelFaces.face_vertex_injective D R _ _
      (CellKernelFaces.next_owner D R hit x)
    exact hj.trans (he ▸ hi).symm
  exact exterior_distinct_triangle_corners D R hit hdeg hp hq f hfit x hx hn hi
    ((hfinish x).symm.trans hj)

/-- One retained noncorner per square side implies corner incidence.
The side of each actual interval is supplied by the raw clockwise
run, independently of the cyclic numbering. -/
theorem square_exterior_corner_incidence
    (hcorner : ∀ p, TargetSideSupport.SquareCorner p → R p)
    (hraw : ∀ d, d.1 = none → TargetSideSupport.CWStep (D.start d) (D.finish d))
    (hside : ∀ p q, R p → R q →
      ¬ TargetSideSupport.SquareCorner p → ¬ TargetSideSupport.SquareCorner q →
      ((p.1 = 0 ∧ q.1 = 0) ∨ (p.1 = 1 ∧ q.1 = 1) ∨
       (p.2 = 0 ∧ q.2 = 0) ∨ (p.2 = 1 ∧ q.2 = 1)) → p = q)
    (a : Retained D R) (ha : a.val.1 = none) :
    TargetSideSupport.SquareCorner (D.start a.val) ∨
      TargetSideSupport.SquareCorner (D.finish (intervalLast D R hit a.val)) := by
  classical
  let p := D.start a.val
  let q := D.finish (intervalLast D R hit a.val)
  change TargetSideSupport.SquareCorner p ∨ TargetSideSupport.SquareCorner q
  by_cases hp : TargetSideSupport.SquareCorner p
  · exact Or.inl hp
  by_cases hq : TargetSideSupport.SquareCorner q
  · exact Or.inr hq
  exfalso
  have hrun := interval_spec D R hit a.val
  have hc : TargetSideSupport.CWStep p q :=
    TargetSideSupport.square_run_clockwise D R hcorner hraw hrun.1 ha
  have he : p = q := hside p q a.property hrun.2 hp hq (by
    rcases hc with h | h | h | h
    · exact Or.inl ⟨h.1,h.2.1⟩
    · exact Or.inr (Or.inl ⟨h.1,h.2.1⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨h.1,h.2.1⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h.1,h.2.1⟩)))
  rw [he] at hc
  rcases hc with h | h | h | h <;> exact (lt_irrefl _ h.2.2)

end
end PolygonDissection.TargetBoundaryIncidence

#print axioms PolygonDissection.TargetBoundaryIncidence.exterior_distinct_triangle_corners
#print axioms PolygonDissection.TargetBoundaryIncidence.next_ne_of_same_owner

#print axioms PolygonDissection.TargetBoundaryIncidence.exterior_alternates_of_balanced

#print axioms PolygonDissection.TargetBoundaryIncidence.triangle_exterior_alternation

#print axioms PolygonDissection.TargetBoundaryIncidence.square_exterior_corner_incidence
