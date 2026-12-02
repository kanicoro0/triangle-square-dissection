import PolygonDissection.OwnerBoundaryDirections
import PolygonDissection.CommonApexClipping

/-! A clipped owner with one rational-direction correspondence is already
impossible. All translations and both orientation choices are retained. -/
namespace PolygonDissection.OwnerBoundaryDirections
open Set ProblemStatement LeafRawPlacement CommonEdgeOwners LeafProjectedArea LeafRawTargetProfile
open RigidRayAction LeafAngleSupply CellFieldPhase CellGridPropagation TargetExteriorAngles
open LeafRealAngleFiber LeafVDAngleBalance ActualHarmonicSupply ProblemNormalization
open scoped Classical
noncomputable section

local notation "K" => RationalDirectionField.field

def squareLine : Fin 4 → Set Plane := ![{p | p.1=0},{p | p.1=1},{p | p.2=0},{p | p.2=1}]
def triangleLine : Fin 3 → Set Plane := ![{p | p.2=0},{p | TargetTriangleSides.leftSlack p=0},
  {p | TargetTriangleSides.rightSlack unitAreaSide p=0}]

theorem square_cover : frontier (square 1)⊆⋃ j, squareLine j := by
  intro x hx
  rcases TargetSideSupport.square_frontier_side 1 x hx with a|a|a|a
  all_goals apply mem_iUnion.mpr
  exacts [⟨0,a⟩,⟨1,a⟩,⟨2,a⟩,⟨3,a⟩]

theorem triangle_cover : frontier (triangle unitAreaSide)⊆⋃ j, triangleLine j := by
  intro x hx
  rcases TargetTriangleSides.frontier_slack _ unit_side_pos x hx with a|a|a
  all_goals apply mem_iUnion.mpr
  exacts [⟨0,a⟩,⟨1,a⟩,⟨2,a⟩]

private theorem reverse_dir {p q : Plane} (ne : p≠q) (h : RayOver K (displacement p q)) :
    RayOver K (displacement q p) := by
  have eq : displacement q p = -displacement p q := by apply Complex.ext <;> simp [displacement] <;> ring
  exact eq ▸ ray_neg (displacement_ne _ _ ne.symm) h

theorem square_aligned (j : Fin 4) : aligned K (squareLine j) := by
  intro p hp q hq ne
  have good (x y : Plane) (st : TargetSideSupport.CWStep x y) : RayOver K (displacement y x) := by
    apply field_of_grid rational_grid_field
    rcases square_step_phase _ _ st with h|h|h|h
    exacts [⟨3,h.2⟩,⟨-3,by simpa using h.2⟩,⟨6,h.2⟩,⟨0,by simpa using h.2⟩]
  have either : TargetSideSupport.CWStep p q ∨ TargetSideSupport.CWStep q p := by
    fin_cases j
    · change p.1=0 at hp; change q.1=0 at hq
      rcases lt_trichotomy p.2 q.2 with h|e|h
      exacts [Or.inl (.inl ⟨hp,hq,h⟩),(ne (Prod.ext (hp.trans hq.symm) e)).elim,Or.inr (.inl ⟨hq,hp,h⟩)]
    · change p.1=1 at hp; change q.1=1 at hq
      rcases lt_trichotomy p.2 q.2 with h|e|h
      exacts [Or.inr (.inr (.inl ⟨hq,hp,h⟩)),(ne (Prod.ext (hp.trans hq.symm) e)).elim,Or.inl (.inr (.inl ⟨hp,hq,h⟩))]
    · change p.2=0 at hp; change q.2=0 at hq
      rcases lt_trichotomy p.1 q.1 with h|e|h
      exacts [Or.inr (.inr (.inr (.inl ⟨hq,hp,h⟩))),(ne (Prod.ext e (hp.trans hq.symm))).elim,Or.inl (.inr (.inr (.inl ⟨hp,hq,h⟩)))]
    · change p.2=1 at hp; change q.2=1 at hq
      rcases lt_trichotomy p.1 q.1 with h|e|h
      exacts [Or.inl (.inr (.inr (.inr ⟨hp,hq,h⟩))),(ne (Prod.ext e (hp.trans hq.symm))).elim,Or.inr (.inr (.inr (.inr ⟨hq,hp,h⟩)))]
  exact either.elim (good p q) (fun h => reverse_dir ne (good q p h))

theorem triangle_aligned (j : Fin 3) : aligned K (triangleLine j) := by
  intro p hp q hq ne
  have good (x y : Plane) (st : TargetTriangleSides.CWStep unitAreaSide x y) : RayOver K (displacement y x) := by
    apply field_of_grid rational_grid_field
    rcases triangle_step_phase _ _ _ st with h|h|h
    exacts [⟨6,h.2⟩,⟨2,h.2⟩,⟨-2,by simpa using h.2⟩]
  have either : TargetTriangleSides.CWStep unitAreaSide p q ∨ TargetTriangleSides.CWStep unitAreaSide q p := by
    rcases lt_trichotomy p.1 q.1 with h|e|h
    · fin_cases j
      exacts [Or.inr (.inl ⟨hq,hp,h⟩),Or.inl (.inr (.inl ⟨hp,hq,h⟩)),Or.inl (.inr (.inr ⟨hp,hq,h⟩))]
    · exfalso; apply ne; apply Prod.ext e
      fin_cases j
      · exact hp.trans hq.symm
      · change Real.sqrt 3*p.1-p.2=0 at hp; change Real.sqrt 3*q.1-q.2=0 at hq
        rw [e] at hp; linarith
      · change Real.sqrt 3*(unitAreaSide-p.1)-p.2=0 at hp; change Real.sqrt 3*(unitAreaSide-q.1)-q.2=0 at hq
        rw [e] at hp; linarith
    · fin_cases j
      exacts [Or.inl (.inl ⟨hp,hq,h⟩),Or.inr (.inr (.inl ⟨hq,hp,h⟩)),Or.inr (.inr (.inr ⟨hq,hp,h⟩))]
  exact either.elim (good p q) (fun h => reverse_dir ne (good q p h))

variable {P : Fin 3 → Set Plane} {f : Fin 3 → RigidMotion}
variable {t : Raw (withExterior (triangle unitAreaSide) P)}
variable {s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))}

theorem clipped_impossible (h : Supply f t s) (i : Fin 3) (a b : Plane) (ne : a≠b)
    (src : RayOver K (displacement b a)) (dst : RayOver K (displacement ((f i).toEquiv b) ((f i).toEquiv a)))
    (clip : (f i).toEquiv '' P i=square 1 ∩ (f i).toEquiv '' triangle unitAreaSide) : False := by
  let g := (f i).toEquiv
  let law : ScaleLaw g 1 := fun x y => by simpa [g] using (f i).preserves x y
  let H := scaleHomeomorph g 1 one_ne_zero law
  let B := Sum.elim squareLine (fun j => g '' triangleLine j)
  have good (j) : aligned K (B j) := by
    cases j with
    | inl j => exact square_aligned j
    | inr j => exact aligned_image K (f i) a b ne src dst (triangle_aligned j)
  have cover : frontier (withExterior (square 1) (fun j => (f j).toEquiv '' P j) (some i))⊆⋃ j, B j := by
    change frontier ((f i).toEquiv '' P i)⊆_
    rw [clip]
    intro x hx
    rcases frontier_inter_subset _ _ hx with left|right
    · obtain ⟨j,hj⟩ := mem_iUnion.mp (square_cover left.1)
      exact mem_iUnion.mpr ⟨Sum.inl j,hj⟩
    · have ht : x∈frontier (H '' triangle unitAreaSide) := right.2
      rw [← H.image_frontier] at ht
      obtain ⟨y,hy,rfl⟩ := ht
      obtain ⟨j,hj⟩ := mem_iUnion.mp (triangle_cover hy)
      exact mem_iUnion.mpr ⟨Sum.inr j,y,hj,rfl⟩
  have placed (j) := simplePolygon_image (f j).toEquiv 1 one_ne_zero
    (fun x y => by simpa using (f j).preserves x y) (h.simple j)
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) h.simple h.triangleCover h.triangleDisjoint
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square placed h.squareCover h.squareDisjoint
  obtain ⟨seed,_,_⟩ := LeafLengthMoment.has_sixty t f h.simple h.triangleCover h.squareCover h.triangleDisjoint i
  apply RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth (h.angles i K seed _)
  intro c own _
  rw [← Raw.angles_congruent t s tc tr sc sr f (fun _ => rfl) c]
  exact owner_angles s i K B good cover _ own

end
end PolygonDissection.OwnerBoundaryDirections
#print axioms PolygonDissection.OwnerBoundaryDirections.clipped_impossible
