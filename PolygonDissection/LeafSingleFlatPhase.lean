import PolygonDissection.LeafSingleFlatScale
import PolygonDissection.LeafShapeParameter
import PolygonDissection.RationalDirectionField

/-! With at most one pass, some absolute motion is off the rational
angle grid. A common one-parameter phase has algebraic half-angle tangent. -/
namespace PolygonDissection.LeafSingleFlatPhase
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafSingleFlatLine
open LeafProjectedArea LeafRawTargetProfile LeafRigidOrientation CellFieldPhase
open scoped Classical
noncomputable section
variable {A : Type*} [Fintype A] {P : A → Set Plane}
variable (f : A → RigidMotion) (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i)=triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
variable (few : Subsingleton (Pass t triangleCorners ⊕ Pass s squareCorners))

theorem matrix_of_column (K : Subfield ℝ) (g : RigidMotion) (hx : (colX g).1 ∈ K) (hy : (colX g).2 ∈ K) :
    MatrixOver K g := by
  obtain ⟨h,k,l⟩ := orthonormal g
  rcases RigidRayAction.columns _ _ _ _ h k l with ⟨u,v⟩|⟨u,v⟩
  · exact ⟨hx,u ▸ K.neg_mem hy,hy,v ▸ hx⟩
  · exact ⟨hx,u ▸ hy,hy,v ▸ K.neg_mem hx⟩

include hp ct cs dt ds few in
theorem nonrational : ∃ i, ∀ q : ℚ, colX (f i) ≠ (Real.cos ((q:ℝ)*Real.pi),Real.sin ((q:ℝ)*Real.pi)) := by
  by_contra! h
  apply RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth
  apply LeafSingleFlatScale.side_mem f t s hp ct cs dt ds few _ RationalDirectionField.sqrt_three
  intro i
  obtain ⟨q,e⟩ := h i
  obtain ⟨x,y⟩ := RationalDirectionField.trig q
  exact matrix_of_column _ _ ((congrArg Prod.fst e) ▸ x) ((congrArg Prod.snd e) ▸ y)

include hp ct cs dt ds few in
theorem algebraic (θ : ℝ) (word : ∀ i, ∃ (q : ℚ) (k : ℤ),
    let α := ((((q:ℝ)*Real.pi : ℝ) : Real.Angle) + k • (θ : Real.Angle))
    colX (f i) = (α.cos,α.sin)) :
    IsAlgebraic RationalDirectionField.field (Real.sin θ/(1+Real.cos θ)) := by
  let F := RationalDirectionField.field
  let u := Real.sin θ/(1+Real.cos θ)
  let E := IntermediateField.adjoin F {u}
  have base {r : ℝ} (hr : r ∈ F) : r ∈ E.toSubfield := E.algebraMap_mem (⟨r,hr⟩ : F)
  have um : u ∈ E := IntermediateField.subset_adjoin F _ (Set.mem_singleton u)
  have hu := LeafLengthMoment.circle_parameter E.toSubfield (Real.cos θ) (Real.sin θ)
    (Real.cos_sq_add_sin_sq θ) um
  have angle : (θ : Real.Angle) ∈ phases E.toSubfield := hu
  apply LeafLengthMoment.algebraic_parameter F (RationalDirectionField.side_not_mem _ unit_side_pos unit_side_fourth) u
  apply LeafSingleFlatScale.side_mem f t s hp ct cs dt ds few E.toSubfield (base RationalDirectionField.sqrt_three)
  intro i
  obtain ⟨q,k,c⟩ := word i
  have h := RationalDirectionField.trig q
  have b : ((((q:ℝ)*Real.pi : ℝ) : Real.Angle)) ∈ phases E.toSubfield := ⟨base h.1,base h.2⟩
  have p := (phases E.toSubfield).add_mem b ((phases E.toSubfield).zsmul_mem angle k)
  exact matrix_of_column _ _ ((congrArg Prod.fst c) ▸ p.1) ((congrArg Prod.snd c) ▸ p.2)

end
end PolygonDissection.LeafSingleFlatPhase
#print axioms PolygonDissection.LeafSingleFlatPhase.nonrational
#print axioms PolygonDissection.LeafSingleFlatPhase.algebraic
