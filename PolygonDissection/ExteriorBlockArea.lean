import PolygonDissection.ExteriorBlockPhase
import PolygonDissection.LeafSingleFlatPhase

/-! The local exterior exit composed with projected area on the original
two placements. The only directional readout is for the three motion
columns and one straight ray per genuine pass. Ordinary bends are absent. -/
namespace PolygonDissection.ExteriorBlockPhase
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea
open LeafFieldLine LeafSingleFlatLine LeafRawTargetProfile LeafRigidOrientation
open CellOwnerWitness
noncomputable section

def phaseSpace {G : Type*} (x : G → ℝ) (δ : ℝ) : Submodule ℚ ℝ :=
  Submodule.span ℚ (insert 1 (insert δ (Set.range x)))

private theorem phaseSpace_le {G : Type*} (x : G → ℝ) (δ : ℝ)
    (h : δ ∈ rationalLine ∧ ∀ g, x g ∈ rationalLine) : phaseSpace x δ ≤ rationalLine := by
  apply Submodule.span_le.mpr
  rintro v (rfl|rfl|⟨g,rfl⟩)
  · exact ⟨1,Rat.cast_one⟩
  · exact h.1
  · exact h.2 g

def unitRay (α : ℝ) : Plane := (Real.cos (α*Real.pi), Real.sin (α*Real.pi))

def passRay {A : Type*} [Fintype A] {Q : Option A → Set Plane}
    (w : Raw Q) (C : Finset Plane) (S : Submodule ℚ ℝ) : Prop :=
  ∀ a : Pass w C, ∃ α ∈ S, ∃ t : ℝ,
    (w.data.finish a.val.val).1 - (w.data.start a.val.val).1 = (unitRay α).1*t ∧
    (w.data.finish a.val.val).2 - (w.data.start a.val.val).2 = (unitRay α).2*t

private theorem flat_over {A : Type*} [Fintype A] {Q : Option A → Set Plane}
    (w : Raw Q) (C : Finset Plane) (cv : Covers w C) {S : Submodule ℚ ℝ}
    (sub : S ≤ rationalLine) (h : passRay w C S) :
    FlatDirections w RationalDirectionField.field C cv := by
  apply LeafSingleFlatScale.incoming
  intro a
  obtain ⟨α,hα,t,hx,hy⟩ := h a
  obtain ⟨q,rfl⟩ := mem_line.mp (sub hα)
  obtain ⟨cx,sy⟩ := RationalDirectionField.trig q
  exact (LeafFieldLine.dart _ w _).mpr ⟨(⟨_,cx⟩,⟨_,sy⟩),t,hx,hy⟩

/-- Conditional actual dissection exclusion. In the normalized mixed charts,
one motion is the identity, one a rotation and one conjugation; undoing the
two charts uses the two exterior phases. Consequently the required original
angles are rational linear combinations of the listed phases. -/
theorem impossible {A G : Type*} [Fintype A] {P : A → Set Plane}
    (f : A → RigidMotion) (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j))))
    (x : G → ℝ) (δ : ℝ) (E : G → G → Prop)
    (row : ∀ u v, E u v → ∃ (sg : Bool) (n : ℤ) (c : ℚ),
      x v = Signed sg (x u) + (n:ℝ)*δ+c)
    (half : ∃ n k : ℤ, (n:ℝ)*δ = 2*(k:ℝ)+1)
    (anchor : ∃ (g : G) (j : ℤ) (c : ℚ), x g = -x g+(j:ℝ)*δ+c)
    (connected : ∀ u v, Relation.EqvGen E u v)
    (motion : ∀ i, ∃ α ∈ phaseSpace x δ, colX (f i) = unitRay α)
    (pt : passRay t triangleCorners (phaseSpace x δ))
    (ps : passRay s squareCorners (phaseSpace x δ)) : False := by
  have sub := phaseSpace_le x δ (all_rational x δ E row half anchor connected)
  apply RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth
  apply side_mem_of_flat_control f t s hp ct cs dt ds _ RationalDirectionField.sqrt_three
  · intro i
    obtain ⟨α,ha,hm⟩ := motion i
    obtain ⟨q,rfl⟩ := mem_line.mp (sub ha)
    have h := RationalDirectionField.trig q
    apply LeafSingleFlatPhase.matrix_of_column
    · rw [hm]; exact h.1
    · rw [hm]; exact h.2
  · exact flat_over t triangleCorners _ sub pt
  · exact flat_over s squareCorners _ sub ps

end
end PolygonDissection.ExteriorBlockPhase
#print axioms PolygonDissection.ExteriorBlockPhase.impossible
