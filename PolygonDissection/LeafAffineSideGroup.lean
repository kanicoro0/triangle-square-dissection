import PolygonDissection.LeafRigidLineScore
import PolygonDissection.LeafActualAffineSide

/-! Read an actual supporting-line path in the group of relative physical
isometries, retaining its position and the choice of open half-plane. -/
namespace PolygonDissection.LeafAffineLineBalance
open Set ProblemStatement LeafRigidOrientation LeafRawPlacement TargetCornerOwnership CommonEdgeOwners
open scoped Classical
noncomputable section

variable {A : Type*} (f : A → RigidMotion) (b : A)
def physicalGroup : Subgroup (Equiv.Perm Plane) :=
  Subgroup.closure (Set.range fun i => (f i).toEquiv.trans (f b).toEquiv.symm)

private def readFlag (r : Flag) (x : Plane) : ℝ :=
  score r.2.1 r.2.2 (if r.1 then (f b).toEquiv x else x)

theorem physical_word {used : A → Plane → Plane → Prop} {r s : Flag} (h : Connected f used r s) :
    ∃ g ∈ physicalGroup f b, ∃ k : ℝ, 0 < k ∧ ∀ x, readFlag f b s (g x) = k * readFlag f b r x := by
  induction h with
  | rel x y h =>
    cases h with
    | along s p v c k hk =>
      exact ⟨1,(physicalGroup f b).one_mem,k,hk,fun x => score_shift p v _ c k⟩
    | move i p q h k =>
      refine ⟨(f i).toEquiv.trans (f b).toEquiv.symm,Subgroup.subset_closure ⟨i,rfl⟩,1,zero_lt_one,?_⟩
      intro x
      simpa [readFlag] using score_move (f i) p q x k
  | refl x => exact ⟨1,(physicalGroup f b).one_mem,1,zero_lt_one,fun _ => (one_mul _).symm⟩
  | symm x y _ ih =>
    obtain ⟨g,hg,k,hk,e⟩ := ih
    refine ⟨g⁻¹,(physicalGroup f b).inv_mem hg,k⁻¹,inv_pos.mpr hk,?_⟩
    intro z
    have hz := e (g.symm z)
    rw [g.apply_symm_apply] at hz
    rw [hz,← mul_assoc,inv_mul_cancel₀ hk.ne',one_mul]; rfl
  | trans x y z _ _ left right =>
    obtain ⟨g,hg,k,hk,e⟩ := left
    obtain ⟨g',hg',k',hk',e'⟩ := right
    exact ⟨g'*g,(physicalGroup f b).mul_mem hg' hg,k'*k,mul_pos hk' hk,
      fun w => by rw [Equiv.Perm.mul_apply,e',e,mul_assoc]⟩

def ReversesSide (g : Equiv.Perm Plane) (i j : Fin 3) : Prop :=
  let p := corner unitAreaSide i
  let v := corner unitAreaSide j-p
  ∃ k : ℝ, 0 < k ∧ ∀ x, score p v (g x) = -k * score p v x

theorem reverses_support {P : A → Set Plane} [Fintype A]
    (t : Raw (withExterior (triangle unitAreaSide) P)) (h : SideReversal t f) :
    ∃ i j : Fin 3, i ≠ j ∧ ∃ g ∈ physicalGroup f b, ReversesSide g i j := by
  obtain ⟨i,j,hij,path⟩ := h
  obtain ⟨g,hg,k,hk,e⟩ := physical_word f b path
  refine ⟨i,j,hij,g,hg,k,hk,?_⟩
  intro x
  have eq := e x
  simp only [readFlag,Bool.false_eq_true,if_false] at eq
  dsimp [score,AffineSectorTransport.det] at eq ⊢
  linarith only [eq]

theorem of_normalized (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      SideReversal t f ∧ ∀ b, ∃ i j : Fin 3, i ≠ j ∧ ∃ g ∈ physicalGroup f b, ReversesSide g i j := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,_⟩ := LeafRawPair.exists_of_normalized h
  have rev := of_placements t f s hp ct cs dt ds
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,rev,fun b => reverses_support f b t rev⟩

end
end PolygonDissection.LeafAffineLineBalance
#print axioms PolygonDissection.LeafAffineLineBalance.of_normalized
