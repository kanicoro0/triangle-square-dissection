import PolygonDissection.LeafGridOfSqrtThree
import PolygonDissection.LeafSoleCornerAngle

/-! The angle field of each actual piece needs no auxiliary constant.
One arbitrary true angle may be omitted from the generators. -/
namespace PolygonDissection.LeafLengthMoment
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea LeafRawTargetProfile
open LeafRealAngleFiber LeafVDAngleBalance
noncomputable section
variable {P : Fin 3 → Set Plane}
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (f : Fin 3 → RigidMotion)
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

include s in
theorem angle_field_without_constants (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (hang : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P),
      realAngle s.data s.cornerEquivalence (intrinsicCongr f (fun _ => rfl) c) = realAngle t.data t.cornerEquivalence c)
    (i : Fin 3) (K : Subfield ℝ) (skipped : RealCorner (Q := withExterior (triangle unitAreaSide) P))
    (rest : ∀ c : RealCorner (Q := withExterior (triangle unitAreaSide) P), c.val.1 = i →
      c ≠ skipped → realAngle t.data t.cornerEquivalence c ∈ angleUnits K) : unitAreaSide ∈ K := by
  classical
  have all (c : RealCorner (Q := withExterior (triangle unitAreaSide) P)) (own : c.val.1 = i) :
      realAngle t.data t.cornerEquivalence c ∈ angleUnits K := by
    by_contra bad
    have eq : c = skipped := by by_contra ne; exact bad (rest c own ne)
    obtain ⟨d,ne,hd⟩ := second_exception_any_field t i K (⟨own,bad⟩ : ExceptionalAt t i K c)
    exact hd.2 (rest d hd.1 (eq ▸ ne.symm))
  obtain ⟨c,own,sixty⟩ := has_sixty t f hp ct cs dt i
  have sine := ((unit_mem_iff K _).mp (all c own)).2
  change Real.sin (realAngle t.data t.cornerEquivalence c * (Real.pi/6)) ∈ K at sine
  rw [sixty,show (2:ℝ)*(Real.pi/6) = Real.pi/3 by ring,Real.sin_pi_div_three] at sine
  have hs : Real.sqrt 3 ∈ K := by convert K.add_mem sine sine using 1 <;> ring
  exact owner_angles_generate t f s hp ct cs dt ds hang i K (grid_of_sqrt_three K hs) hs all

end
end PolygonDissection.LeafLengthMoment
#print axioms PolygonDissection.LeafLengthMoment.angle_field_without_constants
