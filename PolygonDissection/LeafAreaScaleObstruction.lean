import PolygonDissection.LeafProjectedRigidFaces
import PolygonDissection.LeafProjectedFlatControl
import PolygonDissection.LeafRawPair
import PolygonDissection.TargetScaleFunctional

/-! A necessary base-field condition on the *same* two actual placements.
There are no component labels, boundary roots or leaf matching inputs. -/
namespace PolygonDissection.LeafProjectedArea

open Set ProblemStatement LeafRawPlacement LeafRigidCorners CommonEdgeOwners LeafRawTargetProfile
open CellOwnerWitness
noncomputable section

variable {A : Type*} [Fintype A] {P : A → Set Plane} (f : A → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

private theorem triangle_covers (d : Occurrence t.n t.s) (he : d.1 = none)
    (ht : trueCorner (withExterior (triangle unitAreaSide) P d.1) (t.data.start d)) :
    t.data.start d ∈ triangleCorners := (triangle_stop_iff t d he).mp ht

private theorem square_covers {U : A → Set Plane} (r : Raw (withExterior (square 1) U))
    (d : Occurrence r.n r.s) (he : d.1 = none)
    (ht : trueCorner (withExterior (square 1) U d.1) (r.data.start d)) :
    r.data.start d ∈ squareCorners := (square_stop_iff r d he).mp ht

def TriangleFlatDirections (K : Subfield ℝ) : Prop :=
  FlatDirections t K triangleCorners (triangle_covers t)

def SquareFlatDirections {U : A → Set Plane} (r : Raw (withExterior (square 1) U)) (K : Subfield ℝ) : Prop :=
  FlatDirections r K squareCorners (square_covers r)

/-- On the real pieces, a smaller field controlling the motions and only the
incoming directions at genuine flat passes must already contain the triangle
side. The translation vectors are arbitrary real vectors. -/
theorem side_mem_of_flat_control
    (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide) (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j))))
    (K : Subfield ℝ) (hu : Real.sqrt 3 ∈ K) (hm : ∀ i, MatrixOver K (f i))
    (ht : TriangleFlatDirections t K) (hs : SquareFlatDirections s K) : unitAreaSide ∈ K := by
  classical
  by_contra hn
  obtain ⟨ℓ,h1,ha⟩ := RationalAngleScales.target_functional K _ hn
  let u : K := ⟨_,hu⟩
  have bt := balance_of_flat_directions t K triangleCorners (triangle_covers t) ℓ
    (exterior_triangle_direction K t u rfl) ht
  have bs := balance_of_flat_directions s K squareCorners (square_covers s) ℓ
    (exterior_square_direction K s) hs
  have hq (i : A) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨cT,rT,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨cS,rS,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  exact impossible_of_balanced_faces K ℓ t s bt bs h1 ha u rfl 1 (fun i => by
    rw [one_mul]; exact (rigid_face_value t s K ℓ (some i) (some i) (f i) cT rT cS rS rfl (hm i)).symm)

/-- Select the real witnesses once, before quantifying over candidate fields. -/
theorem normalized_field_condition
    (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      ∀ K : Subfield ℝ, Real.sqrt 3 ∈ K → (∀ i, MatrixOver K (f i)) →
        TriangleFlatDirections t K → SquareFlatDirections s K → unitAreaSide ∈ K := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,_⟩ := LeafRawPair.exists_of_normalized h
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,side_mem_of_flat_control f t s hp ct cs dt ds⟩

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.normalized_field_condition
