import PolygonDissection.ExteriorActualStar
import PolygonDissection.ExteriorStarInsert
import PolygonDissection.ExteriorLayoutClosure

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellKernelCount CellKernelMarking CellKernelOrders CellKernelWord
open LeafProjectedArea LeafSingleFlatLine LeafRealPieces LeafActualVD LeafRawDemand LeafActualPairing
open LeafGeometricPairing LeafPairTransport ExteriorChordWinding ExteriorZeroLeaves
open scoped Classical
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 12000

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)



local notation "L" => LeafPairTransport.Leaf (I T S)

/-- Two separated stars always use the literal two-singleton layout,
including when both lie on the same disk and share outer endpoints. -/
theorem separated_selected {n profile x y} (mem : profile∈recorded n)
    (stops : (base profile).2=[x,y]) {c1 c2 : Bool × Plane}
    (A : Assembly f t s (base profile).1 _ (outsideLeaf f t s))
    (i j : Fin (base profile).1.vertices.size) (ix : i.val=x) (jy : j.val=y)
    (atI : (A.placed.name i).val=c1) (atJ : (A.placed.name j).val=c2)
    (a : ActualStar f t s c1) (b : ActualStar f t s c2)
    (full : Function.Bijective (Sum.elim (Sum.elim (outsideLeaf f t s) a.arms) b.arms))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    ∃ a b m, lookup n a b=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun j : Fin m.vertices.size => D.point j) (fun j => m.vertices[j.val]!.weight)
        (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧ TableRows m (fun k => (D.point k).val) := by
  have low : 2 ≤ (base profile).1.groups := by rcases profile with ⟨_,_,_,_⟩; rfl
  obtain ⟨l,r,m,left,right,step,groups,B,keep⟩ := A.splice_star f t s low i atI a
  obtain ⟨j',idx,same⟩ := keep j
  obtain ⟨l',r',out,left',right',step',_,D,_⟩ := B.splice_star f t s (by omega) j'
    ((congrArg Subtype.val same).trans atJ) b
  obtain ⟨pi,k,h,D,weights,rows⟩ := D.selected f t s full hp ct cs dt ds mem
    (ss:=[[i.val],[j'.val]]) (by
      rw [idx,jy,ix,stops]
      simp only [runs,List.map_cons,List.map_nil]; split <;> simp)
    (fun cap => Layout.step left right (show 0<1 by decide) step
      (Layout.step left' right' (show 0<1 by decide) step' (Layout.done cap)))
  exact ⟨pi,k,out,h,D,weights,rows⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.separated_selected
