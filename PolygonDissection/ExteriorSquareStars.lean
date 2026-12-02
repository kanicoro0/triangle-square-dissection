import PolygonDissection.ExteriorActualStar
import PolygonDissection.ExteriorJoinedStars

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafSingleFlatLine
open LeafActualVD LeafRealPieces LeafActualPairing LeafGeometricPairing LeafPairTransport ExteriorZeroLeaves ExteriorChordWinding
open CellBoundaryChain CellKernelIntervals CellBoundaryTrueReadout LeafProjectedArea CellKernelCount
noncomputable section
open scoped Classical
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "D" => s.data
local notation "K" => augmented D squareCorners
local notation "ex" => sqCover f s
local notation "N" => facePerm D K (augmentedHits s squareCorners ex) (augmented_degree_two D squareCorners)
local notation "pt" => passPoint s squareCorners
local notation "TI" => Internal t triangleCorners (triCover t)
local notation "SI" => Internal s squareCorners ex

private theorem square_three (g : Pass s squareCorners) (e : Fin 3 → SI)
    (edge : ∀ j, ((S).p (e j).val,(S).q (e j).val)=
      ![(pt ((N).symm g.val),pt (N g.val)),(pt g.val,pt ((N).symm g.val)),(pt (N g.val),pt g.val)] j) :
    ∃ a : ActualStar f t s (true,pt g.val), ∀ j, a.arms j=rightLeaf f t s ⟨(e j).val,(e j).property.1⟩ := by
  let arm (j : Fin 3) := rightLeaf f t s ⟨(e j).val,(e j).property.1⟩
  let x := vertex T S ((arm 0).val,false)
  let y := vertex T S ((arm 1).val,false)
  let z := vertex T S ((arm 0).val,true)
  have px : x.val.2=pt ((N).symm g.val) := congrArg Prod.fst (edge 0)
  have py : y.val.2=pt g.val := congrArg Prod.fst (edge 1)
  have pz : z.val.2=pt (N g.val) := congrArg Prod.snd (edge 0)
  have diff : x.val.2≠y.val.2 := by
    intro eq
    exact ((S).edge (e 1).val).1 (eq.symm.trans (px.trans (congrArg Prod.snd (edge 1)).symm))
  refine ⟨⟨x,y,z,Prod.ext rfl py,rfl,rfl,diff,?_,arm,?_⟩,fun _ => rfl⟩
  · rw [px,py,pz]; exact pass_forward s squareCorners ex g
  · intro j; fin_cases j
    · rfl
    · apply Prod.ext
      · rfl
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.snd (edge 1)).trans px.symm))
    · apply Prod.ext
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.fst (edge 2)).trans pz.symm))
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.snd (edge 2)).trans py.symm))

private def twoStars : Fin 3 ⊕ Fin 3 ≃ Fin 2 × Fin 3 where
  toFun := Sum.elim (fun j => (0,j)) (fun j => (1,j))
  invFun p := if p.1=0 then Sum.inl p.2 else Sum.inr p.2
  left_inv := by rintro (a|a) <;> rfl
  right_inv := by rintro ⟨i,j⟩; fin_cases i <;> rfl

theorem square_separate_inventory
    (hq : ∀ i, SimplePolygon ((f i).toEquiv '' P i)) (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (ord : Fin 2 ≃ Pass s squareCorners) (empty : IsEmpty TI)
    (attr : ∀ g : Pass s squareCorners, ¬ onExterior D (pt g.val) ∧ degree D (pt g.val)=3)
    (apart : ∀ a b : Pass s squareCorners, a≠b → ∀ d∈arms s squareCorners ex a, d∉arms s squareCorners ex b) :
    ∃ (a : ActualStar f t s (true,pt (ord 0).val)) (b : ActualStar f t s (true,pt (ord 1).val)),
      Function.Bijective (Sum.elim (Sum.elim (outsideLeaf f t s) a.arms) b.arms) := by
  letI := empty
  obtain ⟨names,ends⟩ := separate_runs s squareCorners ex TargetSimpleSquare.simple_unit_square hq cs ds
    (fun g => (attr g).2) (fun g => (attr g).1) apart
  obtain ⟨a,first⟩ := square_three f t s (ord 0) (fun i => names (ord 0,i)) (ends (ord 0))
  obtain ⟨b,second⟩ := square_three f t s (ord 1) (fun i => names (ord 1,i)) (ends (ord 1))
  let inner := ((twoStars.trans (Equiv.prodCongr ord (Equiv.refl _))).trans names).trans (Equiv.emptySum TI SI).symm
  let e := (Equiv.sumAssoc _ _ _).trans ((Equiv.sumCongr (Equiv.refl _) inner).trans
    (splitInventory f t s (triCover t) ex))
  have eq : Sum.elim (Sum.elim (outsideLeaf f t s) a.arms) b.arms=e := by
    funext leaf; rcases leaf with (o|i)|j
    · exact (splitInventory_boundary f t s _ _ o).symm
    · exact first i
    · exact second j
  exact ⟨a,b,eq.symm ▸ e.bijective⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.square_separate_inventory
