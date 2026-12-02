import PolygonDissection.LeafAngleSupply
import PolygonDissection.TargetActualAngle

/-! Geometric direction propagation needed for the all-forest
contradiction, not the finite direction assignment. All predicates
are on the original raw occurrences. The exterior seed and local angular propagation use this same witness. -/
namespace PolygonDissection.CellGridPropagation
open Set AffineSectorTransport GeometricSubdivision
open CellOwnerWitness CellFaceOrder DirectedCells CellIncidence
open CellAngularFiber DirectedAngle LeafAngleSupply LeafRigidCorners
open RigidRayAction TargetExteriorAngles
open scoped ComplexConjugate
noncomputable section

def GridPhase (a : Real.Angle) : Prop :=
  ∃ k : ℤ, a = (((k:ℝ)*(Real.pi/6)) : ℝ)

def Grid (z : ℂ) : Prop := GridPhase (Complex.arg z : Real.Angle)

theorem grid_add {a b : Real.Angle} (ha : GridPhase a) (hb : GridPhase b) :
    GridPhase (a+b) := by
  obtain ⟨i,hi⟩ := ha
  obtain ⟨j,hj⟩ := hb
  refine ⟨i+j,?_⟩
  rw [hi,hj,← Real.Angle.coe_add]
  congr 1
  push_cast
  ring

theorem grid_sub {a b : Real.Angle} (ha : GridPhase a) (hb : GridPhase b) :
    GridPhase (a-b) := by
  obtain ⟨i,hi⟩ := ha
  obtain ⟨j,hj⟩ := hb
  refine ⟨i-j,?_⟩
  rw [hi,hj,← Real.Angle.coe_sub]
  congr 1
  push_cast
  ring

theorem grid_pi : GridPhase (Real.pi : Real.Angle) := by
  refine ⟨6,?_⟩
  congr 1
  norm_num <;> ring

/-- An integral sector propagates the absolute grid predicate in
either direction. The integer is a local witness, not a phase assignment. -/
theorem grid_turn_iff (u v : ℂ) (h : ∃ k : ℤ, turn u v=(k:ℝ)*(Real.pi/6)) :
    Grid u ↔ Grid v := by
  obtain ⟨k,hk⟩ := h
  have hdiff : GridPhase ((Complex.arg v : Real.Angle)-(Complex.arg u : Real.Angle)) :=
    ⟨k,by rw [← turn_coe,hk]⟩
  unfold Grid
  constructor
  · intro hu
    have hv := grid_add hdiff hu
    rwa [sub_add_cancel] at hv
  · intro hv
    have hu := grid_sub hv hdiff
    rwa [sub_sub_cancel] at hu

theorem grid_neg (u : ℂ) (hu : u≠0) (h : Grid u) : Grid (-u) := by
  unfold Grid at *
  rw [Complex.arg_neg_coe_angle hu]
  exact grid_add h grid_pi

theorem grid_scale (u : ℂ) (r : ℝ) (hr : 0<r) :
    Grid ((r:ℂ)*u) ↔ Grid u := by
  unfold Grid
  rw [phase_scale _ _ hr]

/-- The multiplier of a rigid motion is on the grid as soon as one
nonzero direction and its image are. The mirror bit needs no
additional finite witness. -/
theorem multiplier_grid (q z : ℂ) (hq : q≠0) (hz : z≠0)
    (h : Grid z) (him : Grid (q*z) ∨ Grid (q*conj z)) : Grid q := by
  unfold Grid at *
  rcases him with hh|hh
  · rw [Complex.arg_mul_coe_angle hq hz] at hh
    have hg := grid_sub hh h
    rwa [add_sub_cancel_right] at hg
  · rw [Complex.arg_mul_coe_angle hq (by simpa using hz),
      Complex.arg_conj_coe_angle] at hh
    have hg := grid_add hh h
    have he : (Complex.arg q : Real.Angle) + -(Complex.arg z : Real.Angle) +
        (Complex.arg z : Real.Angle) = (Complex.arg q : Real.Angle) := by abel
    rwa [he] at hg

variable {I : Type*} [Fintype I] {n : I → ℕ}
  {v : ∀ i, Fin (n i) → Plane} {s : ∀ i, Fin (n i) → Finset ℝ}
  {Q : I → Set Plane} (D : Data n v s Q)

theorem ray_displacement (d : Occurrence n s) :
    ray D d=displacement (D.finish d) (D.start d) := rfl

theorem twin_ray (d : Occurrence n s) : ray D (D.twin d) = -ray D d := by
  have h1 : D.start (D.twin d)=D.finish d := (D.twin_reverse d).1
  have h2 : D.finish (D.twin d)=D.start d := (D.twin_reverse d).2
  rw [ray_displacement,ray_displacement,h1,h2]
  apply Complex.ext <;> simp [displacement] <;> ring

theorem twin_grid (d : Occurrence n s) (h : Grid (ray D d)) :
    Grid (ray D (D.twin d)) := by
  rw [twin_ray]
  exact grid_neg _ (ray_ne D d) h

theorem rotation_grid (d : Occurrence n s)
    (hall : ∀ x : Occurrence n s, ∃ k : ℤ, rawAngle D x=(k:ℝ)*(Real.pi/6))
    (h : Grid (ray D d)) : Grid (ray D (D.rho d)) := by
  obtain ⟨k,hk⟩ := hall (D.rho d)
  change turn (ray D (D.rho d)) (ray D (D.rho.symm (D.rho d)))=
    (k:ℝ)*(Real.pi/6) at hk
  rw [Equiv.symm_apply_apply] at hk
  exact (grid_turn_iff _ _ ⟨k,hk⟩).mpr h

/-- Local rotation reachability is the original geometric theorem.
No new rotation system or angle-key ordering is selected. -/
theorem vertex_grid
    (hrot : ∀ a b, D.start a=D.start b → ∃ m : ℕ,
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) a=b)
    (hall : ∀ d : Occurrence n s, ∃ k : ℤ, rawAngle D d=(k:ℝ)*(Real.pi/6))
    (a b : Occurrence n s) (he : D.start a=D.start b)
    (ha : Grid (ray D a)) : Grid (ray D b) := by
  obtain ⟨m,hm⟩ := hrot a b he
  rw [← hm]
  clear hm
  induction m with
  | zero => exact ha
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    exact rotation_grid D _ hall ih

/-- Propagate any predicate along local rotations and twin darts, starting
with a single exterior seed in the connected raw placement. -/
theorem propagate_darts (good : Occurrence n s → Prop)
    (hreach : ∀ a b, Relation.ReflTransGen
      (fun p q : Plane => ∃ d, D.start d=p ∧ D.finish d=q)
      (D.start a) (D.start b))
    (vertex : ∀ a b, D.start a = D.start b → good a → good b)
    (twin : ∀ a, good a → good (D.twin a))
    (seed : Occurrence n s) (hseed : good seed) : ∀ d, good d := by
  let P (p : Plane) := ∀ a : Occurrence n s, D.start a=p → good a
  have hP : P (D.start seed) := fun a ha =>
    vertex seed a ha.symm hseed
  have hstep (p q : Plane) (he : ∃ a, D.start a=p ∧ D.finish a=q)
      (hp : P p) : P q := by
    obtain ⟨a,ha,hb⟩ := he
    have hg := twin a (hp a ha)
    have hq : D.start (D.twin a)=q := ((D.twin_reverse a).1).trans hb
    intro d hd
    exact vertex (D.twin a) d (hq.trans hd.symm) hg
  intro d
  have hpath := hreach seed d
  have propagate {q} (path : Relation.ReflTransGen
      (fun p q : Plane => ∃ a, D.start a=p ∧ D.finish a=q) (D.start seed) q) : P q := by
    induction path with
    | refl => exact hP
    | tail _ he ih => exact hstep _ _ he ih
  exact propagate hpath d rfl

/-- Starting from a single outer direction, all raw directions in
the same placement lie in the fixed grid. No matching of raw
subdivisions, finite direction roots, or boundary J is required. -/
theorem all_grid
    (hrot : ∀ a b, D.start a=D.start b → ∃ m : ℕ,
      ((D.rho : Occurrence n s → Occurrence n s)^[m]) a=b)
    (hreach : ∀ a b, Relation.ReflTransGen
      (fun p q : Plane => ∃ d, D.start d=p ∧ D.finish d=q)
      (D.start a) (D.start b))
    (hall : ∀ d : Occurrence n s, ∃ k : ℤ, rawAngle D d=(k:ℝ)*(Real.pi/6))
    (seed : Occurrence n s) (hseed : Grid (ray D seed)) :
    ∀ d : Occurrence n s, Grid (ray D d) := by
  exact propagate_darts D _ hreach (vertex_grid D hrot hall) (twin_grid D) seed hseed


/-- The real true-corner integrality supplied by the all-forest
hypothesis already controls all real raw sectors. Flat corners
have six units, and exterior sectors are the checked target values.
No finite direction variables are used. -/
theorem raw_angles_integral
    (V : Finset Plane)
    (hn : ∀ i, 3≤n i) (hv : ∀ i, Function.Injective (v i))
    (hb : ∀ i, frontier (Q i)=⋃ j, ProblemStatement.edge (v i) j)
    (hs : ∀ i k l, k≠l → ∀ x∈ProblemStatement.edge (v i) k ∩ ProblemStatement.edge (v i) l,
      (x=v i k ∨ x=v i (ProblemStatement.next k)) ∧
      (x=v i l ∨ x=v i (ProblemStatement.next l)))
    (hex : ∀ i j t, t∈s i j ↔ 0≤t ∧ t≤1 ∧
      edgePoint (v i j) (v i (ProblemStatement.next j)) t∈V)
    (hvmem : ∀ i j, v i j∈V)
    (realOwner : I → Prop)
    (hreal : ∀ d : Occurrence n s, realOwner d.1 →
      trueCorner (Q d.1) (D.start d) →
      ∃ k : ℤ, rawAngle D d=(k:ℝ)*(Real.pi/6))
    (hext : ∀ d : Occurrence n s, ¬ realOwner d.1 →
      ∃ k : ℤ, rawAngle D d=(k:ℝ)*(Real.pi/6)) :
    ∀ d : Occurrence n s, ∃ k : ℤ, rawAngle D d=(k:ℝ)*(Real.pi/6) := by
  classical
  intro d
  by_cases h : realOwner d.1
  · by_cases ht : trueCorner (Q d.1) (D.start d)
    · exact hreal d h ht
    · refine ⟨6,?_⟩
      rw [(flat_iff D V hn hv hb hs hex hvmem d).mp ht]
      norm_num <;> ring
  · exact hext d h

theorem square_seed (p q : Plane) (h : TargetSideSupport.CWStep p q) :
    Grid (displacement q p) := by
  rcases square_step_phase p q h with h|h|h|h
  · exact ⟨3,by simpa using h.2⟩
  · exact ⟨-3,by simpa using h.2⟩
  · exact ⟨6,by simpa using h.2⟩
  · exact ⟨0,by simpa using h.2⟩

theorem triangle_seed (a : ℝ) (p q : Plane) (h : TargetTriangleSides.CWStep a p q) :
    Grid (displacement q p) := by
  rcases triangle_step_phase a p q h with h|h|h
  · exact ⟨6,by simpa using h.2⟩
  · exact ⟨2,by simpa using h.2⟩
  · exact ⟨-2,by simpa using h.2⟩

/-- A grid phase gives normalized direction coordinates in any
subfield containing the corresponding integer-grid trigonometry.
The radial norm itself need not belong to the subfield. -/
theorem grid_direction (K : Subfield ℝ) (z : ℂ) (hg : Grid z)
    (hc : ∀ k : ℤ, Real.cos ((k:ℝ)*(Real.pi/6))∈K)
    (hs : ∀ k : ℤ, Real.sin ((k:ℝ)*(Real.pi/6))∈K) :
    ∃ u v : K, z.re=‖z‖*(u:ℝ) ∧ z.im=‖z‖*(v:ℝ) := by
  obtain ⟨k,hk⟩ := hg
  have hc' := congrArg Real.Angle.cos hk
  have hs' := congrArg Real.Angle.sin hk
  simp only [Real.Angle.cos_coe] at hc'
  simp only [Real.Angle.sin_coe] at hs'
  refine ⟨⟨_,hc k⟩,⟨_,hs k⟩,?_ ,?_⟩
  · change z.re=‖z‖*Real.cos ((k:ℝ)*(Real.pi/6))
    rw [← hc']
    exact (Complex.norm_mul_cos_arg z).symm
  · change z.im=‖z‖*Real.sin ((k:ℝ)*(Real.pi/6))
    rw [← hs']
    exact (Complex.norm_mul_sin_arg z).symm

end
end PolygonDissection.CellGridPropagation
