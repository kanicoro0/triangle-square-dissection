import PolygonDissection.SquareSixtyBudget
import PolygonDissection.LeafHarmonicMarks
import PolygonDissection.Algebra.SqrtThreeField

/-! The actual normalized pieces supply distinct apex angles and six other
corners outside the rational inventory. -/
namespace PolygonDissection.SquareSixtyBudget
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement ActualHarmonicSupply
open LeafVDAngleBalance LeafLengthMoment LeafRealAngleFiber LeafProjectedArea SqrtThreeField
open scoped Classical
noncomputable section
variable {P : Fin 3 → Set Plane} {f : Fin 3 → RigidMotion}
variable {t : Raw (withExterior (triangle unitAreaSide) P)}
variable {s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))}
local notation "Corners" => RealCorner (Q := withExterior (triangle unitAreaSide) P)
local notation "θ" => realAngle t.data t.cornerEquivalence

private theorem read_of_rational {x : ℝ} (rat : rationalAngle x) :
    Reads rationals (x*(Real.pi/6)) := by
  obtain ⟨q,rfl⟩ := rat
  refine ⟨1,by decide,-q/6,?_⟩
  rw [show ((1:ℤ):ℝ)*((q:ℝ)*(Real.pi/6))+((-q/6:ℚ):ℝ)*Real.pi=0 by push_cast; ring,
    Real.cos_zero]
  exact rationals.one_mem

theorem actual_inventory (supply : Supply f t s) [Fintype Corners] :
    3≤(Finset.univ.filter (fun c : Corners => θ c=2)).card ∧
    (Finset.univ.filter (fun c : Corners => rationalAngle (θ c))).card+6≤Fintype.card Corners := by
  classical
  choose apex owner angle using has_sixty t f supply.simple supply.triangleCover supply.squareCover supply.triangleDisjoint
  choose a b ne oa ob ua ub using LeafHarmonicMarks.pair f t s supply rationals alpha_irr
  let marks (ij : Fin 3 × Bool) : Corners := if ij.2 then a ij.1 else b ij.1
  have own (ij : Fin 3 × Bool) : (marks ij).val.1=ij.1 := by
    rcases ij with ⟨i,_|_⟩ <;> simp [marks,oa,ob]
  have unread (ij : Fin 3 × Bool) : ¬rationalAngle (θ (marks ij)) := by
    rcases ij with ⟨i,_|_⟩ <;> intro rat
    · exact ub i (read_of_rational rat)
    · exact ua i (read_of_rational rat)
  have inject : Function.Injective marks := by
    rintro ⟨i,k⟩ ⟨j,l⟩ eq
    have ij : i=j := (own _).symm.trans ((congrArg (fun c : Corners => c.val.1) eq).trans (own _))
    subst j
    cases k <;> cases l <;> simp_all [marks]
    exact ne i eq.symm
  let H := Finset.univ.filter (fun c : Corners => θ c=2)
  let I := Finset.univ.filter (fun c : Corners => ¬rationalAngle (θ c))
  let e (i : Fin 3) : H := ⟨apex i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,angle i⟩⟩
  have injE : Function.Injective e := by
    intro i j eq
    exact (owner i).symm.trans ((congrArg (fun c : H => c.val.val.1) eq).trans (owner j))
  let m (ij : Fin 3 × Bool) : I := ⟨marks ij,Finset.mem_filter.mpr ⟨Finset.mem_univ _,unread ij⟩⟩
  have injM : Function.Injective m := fun _ _ eq => inject (congrArg Subtype.val eq)
  have many : 6≤I.card := by simpa using Fintype.card_le_of_injective m injM
  refine ⟨by change 3≤H.card; simpa using Fintype.card_le_of_injective e injE,?_⟩
  have partition := Finset.filter_card_add_filter_neg_card_eq_card
    (s := (Finset.univ : Finset Corners)) (fun c => rationalAngle (θ c))
  simpa [I] using (Nat.add_le_add_left many _ |>.trans partition.le)

end
end PolygonDissection.SquareSixtyBudget
#print axioms PolygonDissection.SquareSixtyBudget.actual_inventory
