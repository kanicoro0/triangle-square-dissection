import PolygonDissection.ExteriorDiskSites
import PolygonDissection.ExteriorComponentCorners
import PolygonDissection.WeightedVertexNames

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafRawVDProfile
open LeafRealPieces LeafRawDemand LeafAngleDemand CellAngularFiber LeafAngleSupply LeafActualVD
open scoped Classical BigOperators
noncomputable section
set_option maxHeartbeats 600000
attribute [local instance] Fintype.ofFinite

def Site.weight (v : Site) : ℤ × ℤ := (v.charge,(v.degree:ℤ)-2)

private theorem embedding_covers {N X : Type*} [Fintype N] [DecidableEq X]
    (e : N ↪ X) (a : N → ℤ × ℤ) (b : X → ℤ × ℤ)
    (atName : ∀ i, a i=b (e i)) (outside : ∀ x∉Set.range e, b x=0) : WeightedVertexNames.Covers e a b := by
  classical
  intro x
  by_cases hx : x∈Set.range e
  · obtain ⟨i,rfl⟩ := hx
    simpa [Finset.sum_filter,e.injective.eq_iff] using atName i
  · have none (i : N) : e i≠x := fun eq => hx ⟨i,eq⟩
    simp [Finset.sum_filter,none,outside x hx]

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => src T S f (fun _ => rfl)
local notation "v" => dst T S f (fun _ => rfl)
local notation "old" => Old t triangleCorners ⊕ Old s squareCorners

/-- Actual weights of all named vertices. In each disk every omitted
ordinary bend contributes zero to both component equations. -/
theorem old_weights (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    ∃ e : old ↪ ↥V,
      (∀ p, (e (.inl p)).val=(false,p.val.val)) ∧ (∀ p, (e (.inr p)).val=(true,p.val.val)) ∧
      WeightedVertexNames.Covers e (Sum.elim (fun p => (physicalSite t triangleCorners false p).weight)
        (fun p => (physicalSite s squareCorners true p).weight))
        (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) := by
  let ht := fun p h => triangle_budget t hp ct dt p h
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  let hs := fun p h => square_budget s hq cs ds p h
  let e := oldVD t s triangleCorners squareCorners 4 3 ht hs (by decide) (by decide)
  letI : Fintype (LeafRealAngleFiber.RealCorner (Q:=withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (LeafRealAngleFiber.raw t.data t.cornerEquivalence)
      (LeafRealAngleFiber.raw_injective t.data t.cornerEquivalence)
  letI : Fintype (LeafRealAngleFiber.RealCorner (Q:=withExterior (square 1) (fun i => (f i).toEquiv '' P i))) :=
    Fintype.ofInjective (LeafRealAngleFiber.raw s.data s.cornerEquivalence)
      (LeafRealAngleFiber.raw_injective s.data s.cornerEquivalence)
  have degT (z : V) (side : z.val.1=false) := LeafActualAngleBridge.degree_T
    (R:=withExterior (square 1) (fun i => (f i).toEquiv '' P i)) t.data t.cornerEquivalence t.corner_coordinates
    f (fun _ => rfl) T S t.piece_start z side
  have degS (z : V) (side : z.val.1=true) := LeafActualAngleBridge.degree_S
    (Q:=withExterior (triangle unitAreaSide) P) s.data s.cornerEquivalence s.corner_coordinates
    f (fun _ => rfl) T S t.piece_start z side
  refine ⟨e,fun _ => rfl,fun _ => rfl,embedding_covers e _ _ ?_ ?_⟩
  · rintro (p|p)
    · have eq := degT (e (.inl p)) rfl
      apply Prod.ext
      · simp [Sum.elim,physicalSite,Site.weight,actualBudget,e,oldVD]
      · change ((trueSectors t.data p.val.val).card:ℤ)-2=_
        congr 2
        exact eq.symm
    · have eq := degS (e (.inr p)) rfl
      apply Prod.ext
      · simp [Sum.elim,physicalSite,Site.weight,actualBudget,e,oldVD]
      · change ((trueSectors s.data p.val.val).card:ℤ)-2=_
        congr 2
        exact eq.symm
  · intro z hz
    have no := outside_old_neutral t s triangleCorners squareCorners 4 3 ht hs
      (by decide) (by decide) z hz
    cases side : z.val.1
    · simp only [side,Bool.false_eq_true,if_false] at no
      have eq := (degT z side).trans no.2
      simp [actualBudget,side,no.1,eq]
    · simp only [side,if_true] at no
      have eq := (degS z side).trans no.2
      simp [actualBudget,side,no.1,eq]

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.old_weights
