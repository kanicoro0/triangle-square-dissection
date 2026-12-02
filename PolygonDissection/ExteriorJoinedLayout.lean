import PolygonDissection.ExteriorPlaceFour
import PolygonDissection.ExteriorRawFour
import PolygonDissection.ExteriorLayoutClosure

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafSingleFlatLine
open LeafActualVD LeafRealPieces LeafActualPairing LeafGeometricPairing LeafPairTransport LeafRawDemand
open ExteriorZeroLeaves ExteriorChordWinding
open scoped Classical
noncomputable section
set_option maxRecDepth 14000
set_option maxHeartbeats 900000
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
local notation "TI" => Internal t triangleCorners (triCover t)
local notation "SI" => Internal s squareCorners (sqCover f s)

abbrev DiagramAt (n : Nat) :=
  ∃ pi k m, lookup n pi k=some m ∧ ∃ D : EndpointDiagram f t s m,
    WeightedVertexNames.Covers (fun j : Fin m.vertices.size => D.point j) (fun j => m.vertices[j.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧ TableRows m (fun k => (D.point k).val)

theorem joined_selected {n : Nat} {pr : ProfileIndex} (mem : pr∈recorded n)
    (A : Assembly f t s (base pr).1 _ (outsideLeaf f t s))
    (i j : Fin (base pr).1.vertices.size)
    (stops : (base pr).2=[i.val,j.val] ∨ (base pr).2=[j.val,i.val])
    {p q : Pass s squareCorners} (ip : (A.placed.name i).val=(true,s.data.start p.val.val))
    (jq : (A.placed.name j).val=(true,s.data.start q.val.val))
    (R : RawFour s squareCorners (sqCover f s) p q) (empty : IsEmpty TI)
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    DiagramAt f t s n := by
  letI := empty
  obtain ⟨chain,point,read⟩ := place_square_four f t s R.kind R.pos R.name R.ends R.distinct R.first R.second
  have a1 : A.placed.name i=chain.z 1 := Subtype.ext (ip.trans ((congrArg (fun pt : Plane => (true,pt)) R.centers.1.symm).trans (point 1).symm))
  have a2 : A.placed.name j=chain.z 2 := Subtype.ext (jq.trans ((congrArg (fun pt : Plane => (true,pt)) R.centers.2.symm).trans (point 2).symm))
  have low : 2 ≤ (base pr).1.groups := by rcases pr with ⟨_,_,_,_⟩; rfl
  obtain ⟨l,r,m,left,right,valid,⟨B⟩⟩ := A.splice_four f t s low i j chain a1 a2
  let inner := R.name.trans (Equiv.emptySum TI SI).symm
  have onto := full_inventory f t s (triCover t) (sqCover f s) inner
    (outside:=outsideLeaf f t s) (inside:=chain.arms)
    (fun x => (splitInventory_boundary f t s _ _ x).symm) (fun x => read x)
  have di : (base pr).1.vertices[i.val]!.disk=true :=
    (congrArg Site.disk (A.placed.read i)).trans (congrArg Prod.fst ip)
  have dj : (base pr).1.vertices[j.val]!.disk=true :=
    (congrArg Site.disk (A.placed.read j)).trans (congrArg Prod.fst jq)
  have mask : R.kind.mask < maskCount [i.val,j.val] := by change R.kind.mask<4; cases R.kind <;> decide
  have shape : [[i.val,j.val]]∈runs (base pr).1 (base pr).2 := by
    rcases stops with h|h <;> rw [h] <;> simp [runs,di,dj]
  obtain ⟨pi,k,idx,D,w,row⟩ := B.selected f t s onto hp ct cs dt ds mem shape
    (fun cap => Layout.step left right mask valid (Layout.done cap))
  exact ⟨pi,k,m,idx,D,w,row⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.joined_selected
