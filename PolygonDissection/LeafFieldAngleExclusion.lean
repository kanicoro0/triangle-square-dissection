import PolygonDissection.LeafIntegralAngleExclusion
import PolygonDissection.RationalDirectionField

/-! The actual corner obstruction works modulo a subgroup larger than
rational angles. Only cosines and sines must lie in the separating field. -/
namespace PolygonDissection.LeafProjectedArea
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRigidCorners CellAngularFiber CellOwnerWitness LeafAngleSupply LeafRealAngleFiber
open CellGridPropagation CellFieldPhase LeafVDAngleBalance
noncomputable section

/-- Normalized angles (units of π/6) whose actual unit directions are over K. -/
def angleUnits (K : Subfield ℝ) : AddSubgroup ℝ :=
  (phases K).comap
    ((Real.Angle.coeHom).comp (AddMonoidHom.mulRight (Real.pi/6)))

theorem unit_mem_iff (K : Subfield ℝ) (x : ℝ) : x ∈ angleUnits K ↔
    ((x*(Real.pi/6) : ℝ) : Real.Angle) ∈ phases K := Iff.rfl

theorem rational_units (q : ℚ) : (q:ℝ) ∈ angleUnits RationalDirectionField.field := by
  have h := RationalDirectionField.trig (q/6)
  rw [unit_mem_iff]
  have he : (q:ℝ)*(Real.pi/6) = ((q/6 : ℚ):ℝ)*Real.pi := by push_cast; ring
  rw [he]
  exact h

theorem rational_grid_field : GridField RationalDirectionField.field := by
  constructor
  · intro k
    exact ((unit_mem_iff _ _).mp (show (k:ℝ) ∈ angleUnits _ by exact_mod_cast rational_units (k:ℚ))).1
  · intro k
    exact ((unit_mem_iff _ _).mp (show (k:ℝ) ∈ angleUnits _ by exact_mod_cast rational_units (k:ℚ))).2

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)

theorem field_rays (K : Subfield ℝ) (grid : GridField K) (ext : ExteriorGridData w)
    (corners : ∀ c, realAngle w.data w.cornerEquivalence c ∈ angleUnits K) :
    ∀ d, RayOver K (ray w.data d) := by
  classical
  obtain ⟨j,_⟩ := true_owner_hits w none
  apply all_rays w.data K w.rotation w.connected _ (⟨none,j⟩ : Occurrence w.n w.s)
    (field_of_grid grid _ (ext.2 _ rfl))
  intro d
  by_cases real : d.1 = none
  · obtain ⟨k,hk⟩ := ext.1 d real
    rw [hk]; exact ⟨grid.1 k,grid.2 k⟩
  by_cases ht : trueCorner (Q d.1) (w.data.start d)
  · obtain ⟨c,_,hd⟩ := raw_covers_kept w.data w.cornerEquivalence w.corner_coordinates
      (w.data.start d) ⟨d,rfl⟩ ⟨real,ht⟩
    have h := (unit_mem_iff K _).mp (corners c)
    unfold realAngle at h
    rwa [hd,div_mul_cancel₀ _ (by positivity : Real.pi/6 ≠ 0)] at h
  · rw [(flat_iff w.data w.vertices w.size w.distinct w.boundary w.intersections
      w.exactParams w.vertex_mem d).mp ht]
    exact pi_mem K

theorem dart_of_phase (K : Subfield ℝ) (d : Occurrence w.n w.s)
    (h : RayOver K (ray w.data d)) : DartDirection w K d := by
  let z := ray w.data d
  change Real.cos z.arg ∈ K ∧ Real.sin z.arg ∈ K at h
  exact ⟨(⟨_,h.1⟩,⟨_,h.2⟩),‖z‖,(Complex.norm_mul_cos_arg z).symm.trans (mul_comm _ _),
    (Complex.norm_mul_sin_arg z).symm.trans (mul_comm _ _)⟩

variable {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

theorem exceptional_corner (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (K : Subfield ℝ) (grid : GridField K) (hu : Real.sqrt 3 ∈ K) (hn : unitAreaSide ∉ K) :
    ∃ c, realAngle t.data t.cornerEquivalence c ∉ angleUnits K := by
  classical
  by_contra! no
  have ht := field_rays t K grid (triangle_exterior_grid t) no
  have hs := field_rays s K grid (square_exterior_grid s) (by
    intro c
    obtain ⟨x,rfl⟩ := (intrinsicCongr f (fun _ => rfl)).surjective c
    rw [hang]; exact no x)
  exact hn (side_mem_of_flat_control f t s hp ct cs dt ds K hu
    (fun i => field_motion t s K ht hs (some i) (some i) (f i) rfl)
    (fun a _ _ => dart_of_phase t K a.val (ht _))
    (fun a _ _ => dart_of_phase s K a.val (hs _)))

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.exceptional_corner
