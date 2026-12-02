import PolygonDissection.LeafActualGridField

/-! Integral corner angles on one placement cannot occur in a normalized
dissection. The other placement is supplied by the same congruences. -/
namespace PolygonDissection.LeafProjectedArea

open Set ProblemStatement LeafRawPlacement LeafRigidCorners LeafRawTargetProfile CommonEdgeOwners
open CellOwnerWitness CellAngularFiber LeafAngleSupply CellGridPropagation LeafRealAngleFiber
open LeafVDAngleBalance
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)

def IntegralCorners := ∀ c : RealCorner (Q := Q), ∃ k : ℤ, realAngle w.data w.cornerEquivalence c = (k : ℝ)

private theorem raw_grid (ints : IntegralCorners w)
    (ext : ∀ d : Occurrence w.n w.s, d.1 = none →
      ∃ k : ℤ, rawAngle w.data d = (k : ℝ)*(Real.pi/6))
    (seed : ∀ d : Occurrence w.n w.s, d.1 = none → Grid (ray w.data d)) : RawGrid w := by
  classical
  obtain ⟨b,_⟩ := true_owner_hits w none
  apply all_grid w.data w.rotation w.connected _ (⟨none,b⟩ : Occurrence w.n w.s) (seed _ rfl)
  apply raw_angles_integral w.data w.vertices w.size w.distinct w.boundary w.intersections
    w.exactParams w.vertex_mem (fun i => i ≠ none)
  · intro d real ht
    obtain ⟨c,_,hd⟩ := raw_covers_kept w.data w.cornerEquivalence w.corner_coordinates
      (w.data.start d) ⟨d,rfl⟩ ⟨real,ht⟩
    obtain ⟨k,hk⟩ := ints c
    unfold realAngle at hk
    rw [hd] at hk
    exact ⟨k,(div_eq_iff (by positivity : Real.pi/6 ≠ 0)).mp hk⟩
  · intro d hn
    exact ext d (not_ne_iff.mp hn)

def ExteriorGridData : Prop :=
  (∀ d : Occurrence w.n w.s, d.1 = none →
    ∃ k : ℤ, rawAngle w.data d = (k:ℝ)*(Real.pi/6)) ∧
  (∀ d : Occurrence w.n w.s, d.1 = none → Grid (ray w.data d))

variable {P U : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) U))

theorem triangle_exterior_grid : ExteriorGridData t := by
  have hX := TargetSimpleTriangle.simple_triangle _ unit_side_pos
  have he := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have dis : Disjoint (triangle unitAreaSide) (interior (withExterior (triangle unitAreaSide) P none)) := by
    change Disjoint _ (interior ((interior (triangle unitAreaSide))ᶜ))
    rw [he.1]; exact disjoint_compl_right
  constructor
  · intro d hd
    have hh := TargetActualAngle.raw_triangle_angle t.data t.vertices _ unit_side_pos
      t.boundary t.exactParams he.2.2 dis _ ⟨d,rfl⟩ hd
    split at hh <;> first | exact ⟨10,hh⟩ | exact ⟨6,hh⟩
  · intro d hd
    exact triangle_seed _ _ _ (TargetTriangleSides.raw_triangle_clockwise t.data t.vertices _
      unit_side_pos t.boundary t.exactParams he.2.2 dis d hd)

theorem triangle_grid_of_integral (h : IntegralCorners t) : RawGrid t :=
  raw_grid t h (triangle_exterior_grid t).1 (triangle_exterior_grid t).2

theorem square_exterior_grid : ExteriorGridData s := by
  have hX := TargetSimpleSquare.simple_unit_square
  have he := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have dis : Disjoint (square 1) (interior (withExterior (square 1) U none)) := by
    change Disjoint _ (interior ((interior (square 1))ᶜ))
    rw [he.1]; exact disjoint_compl_right
  have cv : Convex ℝ (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod]
    exact (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).prod (convex_Icc (0 : ℝ) 1)
  constructor
  · intro d hd
    have hh := TargetActualAngle.raw_square_angle s.data s.vertices s.boundary s.exactParams
      he.2.2 dis hX.1.isClosed cv _ ⟨d,rfl⟩ hd
    split at hh <;> first | exact ⟨9,hh⟩ | exact ⟨6,hh⟩
  · intro d hd
    exact square_seed _ _ (TargetSideSupport.raw_square_clockwise s.data s.vertices
      s.boundary s.exactParams he.2.2 dis hX.1.isClosed cv d hd)

theorem square_grid_of_integral (h : IntegralCorners s) : RawGrid s :=
  raw_grid s h (square_exterior_grid s).1 (square_exterior_grid s).2

variable (f : A → RigidMotion)
variable (sq : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

theorem not_integral_corners
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle sq.data sq.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) =
      realAngle t.data t.cornerEquivalence c) : ¬ IntegralCorners t := by
  intro it
  have gt := triangle_grid_of_integral t it
  have gs := square_grid_of_integral sq (by
    intro c
    obtain ⟨x,rfl⟩ := (intrinsicCongr f (fun _ => rfl)).surjective c
    rw [hang]; exact it x)
  obtain ⟨K,hK,hu,hn⟩ := grid_field_exists
  exact hn (side_mem_of_flat_control f t sq hp ct cs dt ds K hu
    (fun i => grid_motion t sq K hK gt gs (some i) (some i) (f i) rfl)
    (fun a _ _ => grid_dart_direction t K hK gt a.val)
    (fun a _ _ => grid_dart_direction sq K hK gs a.val))

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.not_integral_corners
