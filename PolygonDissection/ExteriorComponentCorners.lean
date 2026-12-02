import PolygonDissection.LeafRawDemand
import PolygonDissection.LeafComponentRestriction
import PolygonDissection.ExteriorConvexInventory

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRealPieces LeafRawDemand LeafVDComponent LeafSharedRawSurplus
open scoped Classical BigOperators
noncomputable section
private theorem multiple_three {X : Type*} [Fintype X] (b : X → ℤ) (p : X → Prop)
    [DecidablePred p] (charge : ∑ x, b x=0) (local₃ : ∀ x, (3:ℤ) ∣ b x + (if p x then 1 else 0)) :
    3 ∣ (Finset.univ.filter p).card := by
  have h := Finset.dvd_sum (s:=Finset.univ) (fun x _ => local₃ x)
  rw [Finset.sum_add_distrib,charge,zero_add,← Finset.sum_filter] at h
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one] at h
  exact_mod_cast h


private theorem excess_branch {X : Type*} [Fintype X] (tips : Finset X) (d : X → Nat) (k : Nat)
    (many : 3≤tips.card) (atTip : ∀ z∈tips, d z=1)
    (eq : 2*(k:ℤ)=2+∑ z, ((d z:ℤ)-2)) : ∃ z, 3≤d z := by
  classical
  by_contra! small
  have bound : (∑ z, ((d z:ℤ)-2)) ≤ ∑ z, (if z∈tips then (-1:ℤ) else 0) := by
    apply Finset.sum_le_sum
    intro z _
    split_ifs with hz
    · rw [atTip z hz]; decide
    · have := small z; omega
  have rhs : (∑ z : X, (if z∈tips then (-1:ℤ) else 0)) = -(tips.card:ℤ) := by
    rw [← Finset.sum_filter]; simp
  rw [rhs] at bound; omega

private theorem local_residue (side t s : Bool) (a b : Nat) :
    (3:ℤ) ∣ (if side then -(12-6*(b:ℤ)-(if s then 3 else 0))
      else 12-6*(a:ℤ)-(if t then 4 else 0)) + (if side=false ∧ t=true then 1 else 0) := by
  cases side <;> cases t <;> cases s <;> simp only [if_true,if_false,Bool.false_eq_true,
    Bool.true_eq_false,false_and,true_and,and_self] <;> omega

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
set_option maxHeartbeats 900000
attribute [local instance] Fintype.ofFinite
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
variable (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))

include hp ct cs dt ds

theorem real_component_equations (r : V) :
    (∑ z : CV u v r, actualBudget t s z.val)=0 ∧
      2*(rank u v r:ℤ)=2+∑ z : CV u v r, ((LeafTreeSupport.degree u v z.val : ℤ)-2) := by
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  exact LeafComponentRestriction.component_supply u v r _ _
    (realize f t s hp ct cs dt ds (t.angles_congruent s tc tr sc sr f (fun _ => rfl)))

/-- Every actual component has a multiple of three triangular corners.
Square corrections disappear modulo three, including split square corners. -/
theorem three_divides_tips (r : V) :
    3 ∣ (Finset.univ.filter (fun z : CV u v r => z.val.val.1=false ∧ z.val.val.2∈triangleCorners)).card := by
  apply multiple_three (fun z : CV u v r => actualBudget t s z.val) _
    (real_component_equations f t s hp ct cs dt ds r).1
  intro z
  simpa only [actualBudget,Raw.budget,decide_eq_true_eq] using
    local_residue z.val.val.1 (decide (z.val.val.2∈triangleCorners))
      (decide (z.val.val.2∈squareCorners)) (CellKernelCount.degree t.data z.val.val.2)
      (CellKernelCount.degree s.data z.val.val.2)

set_option linter.constructorNameAsVariable false in
/-- The component based at any triangle tip contains a genuine VD branch:
its tip count is positive and divisible by three, every tip contributes
minus one to degree excess, and the component rank is nonnegative. -/
theorem branch_at_tip (r : V) (tri : r.val.1=false) (tip : r.val.2∈triangleCorners) :
    ∃ z : CV u v r, 3≤LeafTreeSupport.degree u v z.val := by
  classical
  let tips := Finset.univ.filter (fun z : CV u v r => z.val.val.1=false ∧ z.val.val.2∈triangleCorners)
  have pos : 0<tips.card := Finset.card_pos.mpr ⟨LeafVDComponent.base u v r,
    Finset.mem_filter.mpr ⟨Finset.mem_univ _,tri,tip⟩⟩
  have three := three_divides_tips f t s hp ct cs dt ds r
  change 3 ∣ tips.card at three
  have many : 3≤tips.card := Nat.le_of_dvd pos three
  apply excess_branch tips _ _ many _ (real_component_equations f t s hp ct cs dt ds r).2
  intro z hz
  obtain ⟨side,corner⟩ := (Finset.mem_filter.mp hz).2
  letI : Fintype (LeafRealAngleFiber.RealCorner (Q:=withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (LeafRealAngleFiber.raw t.data t.cornerEquivalence)
      (LeafRealAngleFiber.raw_injective t.data t.cornerEquivalence)
  letI : Fintype (LeafRealAngleFiber.RealCorner (Q:=withExterior (square 1) (fun i => (f i).toEquiv '' P i))) :=
    Fintype.ofInjective (LeafRealAngleFiber.raw s.data s.cornerEquivalence)
      (LeafRealAngleFiber.raw_injective s.data s.cornerEquivalence)
  have d := LeafActualAngleBridge.degree_T (R:=withExterior (square 1) (fun i => (f i).toEquiv '' P i)) t.data t.cornerEquivalence t.corner_coordinates
    f (fun _ => rfl) T S t.piece_start z.val side
  exact d.trans (triangle_corner_profile t hp ct dt f cs z.val.val.2 corner).2

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.real_component_equations
#print axioms PolygonDissection.ExteriorPortWords.three_divides_tips

#print axioms PolygonDissection.ExteriorPortWords.branch_at_tip
