import PolygonDissection.LeafCenterFreeMoment
import PolygonDissection.LeafOrderOfAngles
import PolygonDissection.LeafRigidBarycenter
import PolygonDissection.LeafOwnerExceptions

/-! At least three different owners must have angles outside the chosen
field. This uses the same actual placements on both sides, in either
handedness, with no upper bound on the number of true sides. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open LeafRealAngleFiber LeafVDAngleBalance
open LeafDirectionalBoundary
open scoped Classical
noncomputable section

section Many
variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : A → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

include s in
theorem no_two_exceptional_owners (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (a b : A) (K : Subfield ℝ) (grid : GridField K) (sqrt3 : Real.sqrt 3 ∈ K) (hn : unitAreaSide ∉ K)
    (ang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      c.val.1 ≠ a → c.val.1 ≠ b → realAngle t.data t.cornerEquivalence c ∈ angleUnits K) :
    False := by
  classical
  have fin := order_of_field_angles t f s hp ct cs dt ds hang a b K grid sqrt3 hn ang
  obtain ⟨u,agree⟩ := LeafRigidFiniteOrder.pair_coincidence (f a) (f b) fin
  let v := (f a).toEquiv u
  obtain ⟨ℓ,h₁,ha⟩ := RationalAngleScales.target_functional K unitAreaSide hn
  let L := projectedLength K ℓ
  have hq (i : A) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro x y; rw [one_mul]; exact (f i).preserves x y
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have faces (i : A) : edgeFace s (edge L v) (some i) = edgeFace t (edge L u) (some i) := by
    let w := (f i).toEquiv.symm v
    have image : (f i).toEquiv w = v := (f i).toEquiv.apply_symm_apply _
    have move : edgeFace s (edge L v) (some i) = edgeFace t (edge L w) (some i) := by
      apply transport_rule t s _ _ (f i) _ _ tc tr sc sr rfl
      intro d; exact transport L (f i) w v _ _ (Or.inl image)
    rw [move]
    by_cases h : (f i).toEquiv u = v
    · rw [show w = u from (f i).toEquiv.injective (image.trans h.symm)]
    · apply center_free t i K ℓ _ w u
      intro c own
      exact ang c (fun ha => h (by rw [← own,ha]))
        (fun hb => h (by rw [← own,hb]; exact agree.symm))
  have eq := eq_of_face_moments t f s L u v faces
  have zero : L 1 = 0 := congrArg Subtype.val h₁
  have one : L unitAreaSide = 1 := congrArg Subtype.val ha
  rw [zero,one,zero_mul] at eq
  exact (mul_ne_zero (div_ne_zero one_ne_zero unit_side_pos.ne') (triangle_shoe_ne t)) eq

end Many

section Three
variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : Fin 3 → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

include s in
theorem owner_angles_generate (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (i : Fin 3) (K : Subfield ℝ) (grid : GridField K) (hs : Real.sqrt 3 ∈ K)
    (angles : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      c.val.1 = i → realAngle t.data t.cornerEquivalence c ∈ angleUnits K) : unitAreaSide ∈ K := by
  classical
  by_contra hn
  have third : ∀ k j : Fin 3, j ≠ k+1 → j ≠ k-1 → j = k := by decide
  exact no_two_exceptional_owners t f s hp ct cs dt ds hang (i+1) (i-1) K grid hs hn
    (fun c a b => angles c (third i c.val.1 a b))

include s in
theorem angles_except_one_generate (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (i : Fin 3) (K : Subfield ℝ) (grid : GridField K) (hs : Real.sqrt 3 ∈ K)
    (skipped : RealCorner (Q := withExterior (triangle unitAreaSide) P))
    (rest : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P), c.val.1 = i →
      c ≠ skipped → realAngle t.data t.cornerEquivalence c ∈ angleUnits K) : unitAreaSide ∈ K := by
  classical
  apply owner_angles_generate t f s hp ct cs dt ds hang i K grid hs
  intro c own
  by_contra bad
  have hc : ExceptionalAt t i K c := ⟨own,bad⟩
  have eq : c = skipped := by by_contra ne; exact bad (rest c own ne)
  have unit : (1:ℝ) ∈ angleUnits K := by
    rw [unit_mem_iff]; simp only [one_mul]
    exact ⟨by simpa using grid.1 1,by simpa using grid.2 1⟩
  obtain ⟨d,ne,hd⟩ := second_exception t i K unit hc
  exact hd.2 (rest d hd.1 (eq ▸ ne.symm))

def OwnerSupport (i : Fin 3) : Prop :=
  ∃ c d, c ≠ d ∧ ExceptionalAt t i RationalDirectionField.field c ∧
    ExceptionalAt t i RationalDirectionField.field d ∧
    LeafActualNonforest.ColoredKernelAt f t s c ∧ LeafActualNonforest.ColoredKernelAt f t s d

include s in
theorem owner_support_of_pair (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (i : Fin 3) : OwnerSupport t f s i := by
  classical
  have bad : ∃ c, ExceptionalAt t i RationalDirectionField.field c := by
    by_contra! no
    apply RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth
    apply owner_angles_generate t f s hp ct cs dt ds hang i _ rational_grid_field RationalDirectionField.sqrt_three
    intro c own
    by_contra hn
    exact no c ⟨own,hn⟩
  obtain ⟨c,hc⟩ := bad
  obtain ⟨d,ne,hd⟩ := second_exception t i _ (by simpa using rational_units 1) hc
  have flow (b) (hb : ExceptionalAt t i RationalDirectionField.field b) :=
    LeafActualNonforest.selected_flow f t s hp ct cs dt ds hang b (fun q eq => hb.2 (eq ▸ rational_units q))
  exact ⟨c,d,ne,hc,hd,flow c hc,flow d hd⟩

theorem normalized_owner_support (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      ∀ i, OwnerSupport t f s i := by
  classical
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,hang⟩ := LeafRawPair.exists_of_normalized h
  refine ⟨P,f,t,s,hp,ct,cs,dt,ds,?_⟩
  intro i
  exact owner_support_of_pair t f s hp ct cs dt ds hang i
end Three

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.no_two_exceptional_owners
#print axioms PolygonDissection.LeafLengthMoment.owner_angles_generate
#print axioms PolygonDissection.LeafLengthMoment.normalized_owner_support
#print axioms PolygonDissection.LeafLengthMoment.angles_except_one_generate
