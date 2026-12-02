import PolygonDissection.CellGridPropagation
import PolygonDissection.LeafRawPlacement

/-! The angular periods of each owner are integral, including for nonconvex
pieces. The winding number itself is unnecessary for homogeneous equations. -/
namespace PolygonDissection.LeafOwnerAnglePeriod
open CellOwnerWitness CellFaceOrder DirectedCells CellAngularFiber LeafAngleSupply
open CellGridPropagation DirectedAngle RigidRayAction AffineSectorTransport
open scoped BigOperators
noncomputable section

variable {I : Type*} [Fintype I] {n : I → ℕ} {v : ∀ i, Fin (n i) → Plane}
  {s : ∀ i, Fin (n i) → Finset ℝ} {Q : I → Set Plane} (D : Data n v s Q)

theorem face_period_twelve (i : I) :
    ∃ k : ℤ, ∑ d : FaceCell (s i), (rawAngle D ⟨i,d⟩/(Real.pi/6) - 6) = ((12*k : ℤ) : ℝ) := by
  classical
  let p (d : FaceCell (s i)) := (Complex.arg (ray D ⟨i,d⟩) : Real.Angle)
  have step (d : FaceCell (s i)) :
      ((rawAngle D ⟨i,d⟩ - Real.pi : ℝ) : Real.Angle) = p ((D.face i).symm d) - p d := by
    let a : Occurrence n s := ⟨i,d⟩
    have rev : displacement (D.start (D.phi.symm a)) (D.start a) = -ray D (D.phi.symm a) := by
      rw [ray_displacement,prev_finish]
      apply Complex.ext <;> simp [displacement] <;> ring
    change ((rawAngle D a - Real.pi : ℝ) : Real.Angle) = _
    rw [Real.Angle.coe_sub,rawAngle_turn,turn_coe,rev,Complex.arg_neg_coe_angle (ray_ne _ _)]
    change (p ((D.face i).symm d) + _ - p d - _) = _
    abel
  let S := ∑ d : FaceCell (s i), (rawAngle D ⟨i,d⟩ - Real.pi)
  have zero : (S : Real.Angle) = 0 := by
    change Real.Angle.coeHom (∑ d : FaceCell (s i), _) = 0
    rw [map_sum]
    change (∑ d : FaceCell (s i), ((rawAngle D ⟨i,d⟩ - Real.pi : ℝ) : Real.Angle)) = 0
    simp_rw [step]
    rw [Finset.sum_sub_distrib,(D.face i).symm.sum_comp p,sub_self]
  obtain ⟨k,hk⟩ := Real.Angle.coe_eq_zero_iff.mp zero
  refine ⟨k,?_⟩
  have divide (x : ℝ) : x/(Real.pi/6)-6 = (x-Real.pi)/(Real.pi/6) := by
    field_simp [Real.pi_ne_zero]; ring
  simp_rw [divide]
  rw [← Finset.sum_div]
  change S/(Real.pi/6) = _
  rw [← hk,zsmul_eq_mul]
  push_cast
  field_simp [Real.pi_ne_zero]; ring

theorem face_period (i : I) :
    ∃ k : ℤ, ∑ d : FaceCell (s i), (rawAngle D ⟨i,d⟩/(Real.pi/6) - 6) = k := by
  obtain ⟨k,h⟩ := face_period_twelve D i
  exact ⟨12*k,h⟩

open LeafRawPlacement LeafRealAngleFiber LeafRigidCorners

theorem intrinsic_period_twelve {A : Type*} [Fintype A] [DecidableEq A] {U : Option A → Set Plane}
    (w : Raw U) [Fintype (RealCorner (Q := U))] (i : A) :
    ∃ k : ℤ, (∑ c : RealCorner (Q := U), if c.val.1 = i then
      realAngle w.data w.cornerEquivalence c - 6 else 0) = ((12*k : ℤ) : ℝ) := by
  classical
  let val (d : FaceCell (w.s (some i))) := rawAngle w.data ⟨some i,d⟩/(Real.pi/6) - 6
  let rd (c : RealCorner (Q := U)) := (raw w.data w.cornerEquivalence c).val
  have lift (d) (hn : val d ≠ 0) :
      ∃ c : RealCorner (Q := U), rd c = ⟨some i,d⟩ := by
    have ht : trueCorner (U (some i)) (w.data.start ⟨some i,d⟩) := by
      by_contra h
      have he := (flat_iff w.data w.vertices w.size w.distinct w.boundary w.intersections
        w.exactParams w.vertex_mem ⟨some i,d⟩).mp h
      apply hn
      dsimp [val]
      rw [he]; field_simp [Real.pi_ne_zero]
    obtain ⟨c,_,hc⟩ := raw_covers_kept w.data w.cornerEquivalence w.corner_coordinates
      _ ⟨⟨some i,d⟩,rfl⟩ ⟨by simp,ht⟩
    exact ⟨c,hc⟩
  obtain ⟨k,hk⟩ := face_period_twelve w.data (some i)
  refine ⟨k,?_⟩
  rw [← hk]
  symm
  change ∑ d, val d = _
  apply Finset.sum_bij_ne_zero (fun d _ h => (lift d h).choose)
  · simp
  · intro d _ hd b _ hb same
    have eq := ((lift d hd).choose_spec).symm.trans
      ((congrArg rd same).trans (lift b hb).choose_spec)
    cases eq; rfl
  · intro c _ hn
    by_cases hi : c.val.1 = i
    · have owner : (rd c).1 = some i :=
        (raw_coordinates w.data w.cornerEquivalence w.corner_coordinates c).1.trans (congrArg some hi)
      obtain ⟨d,hd⟩ : ∃ d : FaceCell (w.s (some i)), rd c = ⟨some i,d⟩ := by
        generalize he : rd c = a at owner ⊢
        rcases a with ⟨j,d⟩
        change j = some i at owner
        subst j
        exact ⟨d,rfl⟩
      have nz : val d ≠ 0 := by
        simpa only [hi,if_true,realAngle,← hd,val,rd] using hn
      refine ⟨d,Finset.mem_univ _,nz,?_⟩
      apply raw_injective w.data w.cornerEquivalence
      exact Subtype.ext ((lift d nz).choose_spec.trans hd.symm)
    · simp [hi] at hn
  · intro d _ hn
    let c := (lift d hn).choose
    have he : rd c = ⟨some i,d⟩ := (lift d hn).choose_spec
    have ho : c.val.1 = i := Option.some.inj
      ((raw_coordinates w.data w.cornerEquivalence w.corner_coordinates c).1.symm.trans
        (congrArg Sigma.fst he))
    change val d = if c.val.1 = i then realAngle w.data w.cornerEquivalence c - 6 else 0
    rw [if_pos ho]
    change val d = rawAngle w.data (rd c)/(Real.pi/6)-6
    rw [he]

theorem intrinsic_period {A : Type*} [Fintype A] [DecidableEq A] {U : Option A → Set Plane}
    (w : Raw U) [Fintype (RealCorner (Q := U))] (i : A) :
    ∃ k : ℤ, (∑ c : RealCorner (Q := U), if c.val.1 = i then
      realAngle w.data w.cornerEquivalence c - 6 else 0) = k := by
  obtain ⟨k,h⟩ := intrinsic_period_twelve w i
  exact ⟨12*k,h⟩

end
end PolygonDissection.LeafOwnerAnglePeriod

#print axioms PolygonDissection.LeafOwnerAnglePeriod.face_period

#print axioms PolygonDissection.LeafOwnerAnglePeriod.intrinsic_period
