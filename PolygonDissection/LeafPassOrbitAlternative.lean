import PolygonDissection.LeafTwoPassBound

/-! An orbit disjoint from the exterior and containing an actual pass
must contain both passes. This preliminary dichotomy uses no field. -/
namespace PolygonDissection.LeafPassOrbitAlternative
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafSingleFlatLine LeafTwoExceptionalLines LeafProjectedArea
open scoped Classical
noncomputable section

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i)=triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
local notation "X" => All t s triangleCorners squareCorners
local notation "pos" => site t s triangleCorners squareCorners

def exterior (y : Bool × Set Plane) : Prop :=
  if y.1 then y.2 ∈ exteriorLines s squareCorners else y.2 ∈ exteriorLines t triangleCorners

include hp ct cs dt ds in
theorem alternative (x : X) :
    (∃ y, exterior f t s y ∧ Reaches f y (pos x)) ∨
    (Nat.card X=2 ∧ ∀ z : X, Reaches f (pos x) (pos z)) := by
  classical
  by_cases hit : ∃ y, exterior f t s y ∧ Reaches f y (pos x)
  · exact Or.inl hit
  right
  let mark (y) := Reaches f (pos x) y
  have even := even_orbit t s triangleCorners squareCorners
    (fun d e h => (triangle_stop_iff t d e).mp h) (fun d e h => (square_stop_iff s d e).mp h)
    f (fun _ => rfl) mark (fun i L => by
      have r : Reaches f (false,L) (true,(f i).toEquiv '' L) := .rel _ _ ⟨i,rfl,rfl,rfl⟩
      exact ⟨fun h => .trans _ _ _ h (.symm _ _ r),fun h => .trans _ _ _ h r⟩)
    (fun a he h => hit ⟨_,(show exterior f t s (false,_) from ⟨a,he,rfl⟩),.symm _ _ h⟩)
    (fun a he h => hit ⟨_,(show exterior f t s (true,_) from ⟨a,he,rfl⟩),.symm _ _ h⟩)
  let M := {z : X // mark (pos z)}
  have bound := LeafTwoPassBound.actual_bound f t s hp ct cs dt ds
  have sub : Nat.card M ≤ Nat.card X := Nat.card_le_card_of_injective Subtype.val Subtype.val_injective
  have nz : 0<Nat.card M := Nat.card_pos_iff.mpr ⟨⟨⟨x,.refl _⟩⟩,inferInstance⟩
  change 2 ∣ Nat.card M at even
  change Nat.card X ≤ 2 at bound
  have eq : Nat.card M = Nat.card X := by omega
  have sur : Function.Surjective (Subtype.val : M → X) :=
    (Nat.bijective_iff_injective_and_card _).mpr ⟨Subtype.val_injective,eq⟩ |>.surjective
  exact ⟨by omega,fun z => by obtain ⟨m,rfl⟩ := sur z; exact m.property⟩

end
end PolygonDissection.LeafPassOrbitAlternative
#print axioms PolygonDissection.LeafPassOrbitAlternative.alternative
