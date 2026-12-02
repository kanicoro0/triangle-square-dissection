import PolygonDissection.ActualMarkedLineSupply
import PolygonDissection.LeafPassOrbitAlternative
import PolygonDissection.LeafSharedPhysicalLine
import PolygonDissection.RealHarmonicDescent

/-! Same-witness interface for raw angle fields, arbitrary shifted
harmonics, real flows, flat passes and the common exterior group orbit. -/
namespace PolygonDissection.ActualHarmonicSupply
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafProjectedArea
open LeafLengthMoment LeafRealAngleFiber LeafVDAngleBalance LeafActualNonforest
open LeafRawTargetProfile LeafSingleFlatLine LeafTwoExceptionalLines LeafRigidOrientation
open LeafAffineLineBalance LeafAffineLineParity CellOwnerWitness
noncomputable section

def Reads (K : Subfield ℝ) (θ : ℝ) : Prop :=
  ∃ (n : ℤ), n≠0 ∧ ∃ q : ℚ, Real.cos ((n:ℝ)*θ+(q:ℝ)*Real.pi)∈K

theorem descent {ι : Type*} (θ : ι → ℝ)
    (forces : ∀ L : Subfield ℝ, (∀ i, Real.cos (θ i)∈L ∧ Real.sin (θ i)∈L) → unitAreaSide∈L)
    (K : Subfield ℝ) (h : ∀ i, Reads K (θ i)) : Real.sqrt 3∈K := by
  apply RealNormalScale.scale K (a:=unitAreaSide) (by linarith only [unit_wedge])
  apply forces (RealNormalScale.hull K).toSubfield
  intro i
  obtain ⟨n,ne,q,mem⟩ := h i
  exact RealHarmonicDescent.shifted K n ne q (θ i) mem

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "Corners" => RealCorner (Q := withExterior (triangle unitAreaSide) P)
local notation "X" => All t s triangleCorners squareCorners
local notation "pos" => site t s triangleCorners squareCorners

structure Supply : Prop where
  simple : ∀ i, SimplePolygon (P i)
  triangleCover : (⋃ i, P i)=triangle unitAreaSide
  squareCover : (⋃ i, (f i).toEquiv '' P i)=square 1
  triangleDisjoint : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j)))
  squareDisjoint : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))
  flow : FullIrrationalFlow f t s
  owner : ∀ i, OwnerSupport t f s i
  angles : ∀ i (K : Subfield ℝ) (skip : Corners), (∀ c : Corners, c.val.1=i → c≠skip →
    realAngle t.data t.cornerEquivalence c ∈ angleUnits K) → unitAreaSide∈K
  harmonics : ∀ i (K : Subfield ℝ) (skip : Corners), (∀ c : Corners, c.val.1=i → c≠skip →
    Reads K (realAngle t.data t.cornerEquivalence c*(Real.pi/6))) → Real.sqrt 3∈K
  passBound : Nat.card X≤2
  orbit : ∀ x : X, (∃ y, LeafPassOrbitAlternative.exterior f t s y ∧ Reaches f y (pos x)) ∨
    (Nat.card X=2 ∧ ∀ z : X, Reaches f (pos x) (pos z))
  exterior : ∀ b : Fin 3, ∃ (d : Occurrence t.n t.s) (e : Occurrence s.n s.s),
    d.1=none ∧ e.1=none ∧ ∃ g ∈ physicalGroup f b,
      g '' support t d=(f b).toEquiv.symm '' support s e

theorem of_dissection (a h : ℝ) (ha : 0<a) (hh : 0<h) (T S : Set Plane)
    (tri : RigidImage (triangle a) T) (sq : RigidImage (square h) S)
    (areas : ProblemArea.area T=ProblemArea.area S) (dis : AtMostThree SimplePolygon T S) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)), Supply f t s := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,flow,owners,_⟩ :=
    ActualMarkedLineSupply.of_dissection a h ha hh T S tri sq areas dis
  refine ⟨P,f,t,s,hp,ct,cs,dt,ds,flow,fun i => (owners i).1,fun i => (owners i).2,?_,
    LeafTwoPassBound.actual_bound f t s hp ct cs dt ds,
    LeafPassOrbitAlternative.alternative f t s hp ct cs dt ds,
    LeafSharedExteriorFrame.physical f t s hp ct cs dt ds⟩
  intro i K skip read
  let I := {c : RealCorner (Q := withExterior (triangle unitAreaSide) P) // c.val.1=i ∧ c≠skip}
  let θ (v : I) := realAngle t.data t.cornerEquivalence v.val*(Real.pi/6)
  apply descent θ _ K (fun v => read v.val v.property.1 v.property.2)
  intro L coords
  apply (owners i).2 L skip
  intro c own ne
  exact coords ⟨c,own,ne⟩

end
end PolygonDissection.ActualHarmonicSupply
#print axioms PolygonDissection.ActualHarmonicSupply.of_dissection
