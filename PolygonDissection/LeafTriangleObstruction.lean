import PolygonDissection.LeafAllOwnerObstruction

/-! A three-corner owner must have at least two genuine corner angles
outside the rational-trigonometric field. All witnesses are actual. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open LeafRealAngleFiber LeafVDAngleBalance
open scoped BigOperators Classical
noncomputable section

variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : Fin 3 → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

include s in
theorem triangle_exception (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (i : Fin 3) (card : Nat.card (FaceStops t (some i)) = 3)
    (K : Subfield ℝ) (grid : GridField K) (hs : Real.sqrt 3 ∈ K) (hn : unitAreaSide ∉ K) :
    ∃ c, ExceptionalAt t i K c := by
  classical
  by_contra! none
  have ang : ∀ c, c.val.1 = i → realAngle t.data t.cornerEquivalence c ∈ angleUnits K := by
    intro c own
    by_contra no
    exact none c ⟨own,no⟩
  exact hn (owner_angles_generate t f s hp ct cs dt ds hang i K grid hs ang)

def TwoBadAngles : Prop := ∀ i : Fin 3, Nat.card (FaceStops t (some i)) = 3 →
  ∃ c d, c ≠ d ∧ ExceptionalAt t i RationalDirectionField.field c ∧ ExceptionalAt t i RationalDirectionField.field d

theorem normalized_triangle_obstruction (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      TwoBadAngles t := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,hang⟩ := LeafRawPair.exists_of_normalized h
  refine ⟨P,f,t,s,hp,ct,cs,dt,ds,?_⟩
  intro i n
  obtain ⟨c,hc⟩ := triangle_exception t f s hp ct cs dt ds hang i n _ rational_grid_field
    RationalDirectionField.sqrt_three (RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth)
  obtain ⟨d,ne,hd⟩ := second_exception t i _ (by simpa using rational_units 1) hc
  exact ⟨c,d,ne,hc,hd⟩

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.normalized_triangle_obstruction
