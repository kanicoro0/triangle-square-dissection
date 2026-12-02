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

/-- Recover the entire unmatched inventory when the other disk has no
pass. The center is the designated physical pass in the base site array. -/
private theorem triangle_full
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (single : Nat.card (Pass t triangleCorners)=1) (zero : Nat.card (Pass s squareCorners)=0)
    (g : Pass t triangleCorners) :
    ∃ a : ActualStar f t s (false,t.data.start g.val.val), Function.Bijective (Sum.elim (outsideLeaf f t s) a.arms) := by
  haveI : Subsingleton (Pass t triangleCorners) := (Nat.card_eq_one_iff_unique.mp single).1
  haveI : IsEmpty (Internal s squareCorners (sqCover f s)) :=
    no_internal s squareCorners (sqCover f s) (Finite.card_eq_zero_iff.mp zero)
  obtain ⟨a,names,read⟩ := triangle_star f t s hp ct dt g (fun b => Subsingleton.elim b g)
  let merged := names.trans (Equiv.sumEmpty (Internal t triangleCorners (triCover t))
    (Internal s squareCorners (sqCover f s))).symm
  refine ⟨a,full_inventory f t s (triCover t) (sqCover f s) merged
    (fun x => (splitInventory_boundary f t s _ _ x).symm) ?_⟩
  intro j
  exact read j

private theorem square_full
    (hp : ∀ i, SimplePolygon ((f i).toEquiv '' P i)) (ct : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (single : Nat.card (Pass s squareCorners)=1) (zero : Nat.card (Pass t triangleCorners)=0)
    (g : Pass s squareCorners) :
    ∃ a : ActualStar f t s (true,s.data.start g.val.val), Function.Bijective (Sum.elim (outsideLeaf f t s) a.arms) := by
  haveI : Subsingleton (Pass s squareCorners) := (Nat.card_eq_one_iff_unique.mp single).1
  haveI : IsEmpty (Internal t triangleCorners (triCover t)) :=
    no_internal t triangleCorners (triCover t) (Finite.card_eq_zero_iff.mp zero)
  obtain ⟨a,names,read⟩ := square_star f t s hp ct dt g (fun b => Subsingleton.elim b g)
  let merged := names.trans (Equiv.emptySum (Internal t triangleCorners (triCover t))
    (Internal s squareCorners (sqCover f s))).symm
  refine ⟨a,full_inventory f t s (triCover t) (sqCover f s) merged
    (fun x => (splitInventory_boundary f t s _ _ x).symm) ?_⟩
  intro j
  exact read j

private theorem single_selected {n profile stop} (mem : profile∈recorded n)
    (stops : (base profile).2=[stop]) {center : Bool × Plane}
    (A : Assembly f t s (base profile).1 _ (outsideLeaf f t s))
    (i : Fin (base profile).1.vertices.size) (ix : i.val=stop) (site : (A.placed.name i).val=center)
    (star : ActualStar f t s center) (full : Function.Bijective (Sum.elim (outsideLeaf f t s) star.arms))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    ∃ a b m, lookup n a b=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun j : Fin m.vertices.size => D.point j) (fun j => m.vertices[j.val]!.weight)
        (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧ TableRows m (fun k => (D.point k).val) := by
  have low : 2 ≤ (base profile).1.groups := by rcases profile with ⟨_,_,_,_⟩; rfl
  obtain ⟨l,r,m,okL,okR,valid,_,B,_⟩ := A.splice_star f t s low i site star
  obtain ⟨a,b,h,D,weights,rows⟩ := B.selected f t s full hp ct cs dt ds mem
    (ss:=[[i.val]]) (by rw [stops,←ix]; simp [runs])
    (fun cap => Layout.step okL okR (show 0<1 by decide) valid (Layout.done cap))
  exact ⟨a,b,m,h,D,weights,rows⟩

theorem one_pass_diagram
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (one : Nat.card (Pass t triangleCorners)+Nat.card (Pass s squareCorners)=1) :
    ∃ a b m, lookup 1 a b=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun j : Fin m.vertices.size => D.point j) (fun j => m.vertices[j.val]!.weight)
        (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧ TableRows m (fun k => (D.point k).val) := by
  obtain ⟨i,j,mem,A,⟨ordT,readT⟩,ordS,readS⟩ := actual_base_assembly f t s hp ct cs dt ds
  rw [one] at mem
  let ft := Nat.card (Pass t triangleCorners)
  let fs := Nat.card (Pass s squareCorners)
  let pr : ProfileIndex := (i.val,j.val,ft,fs)
  have counts : (ft=1 ∧ fs=0) ∨ (ft=0 ∧ fs=1) := by change ft+fs=1 at one; omega
  have st := base_stops i.val j.val ft fs
  simp only [getElem!_pos triangleWords i.val i.isLt,getElem!_pos squareWords j.val j.isLt] at st
  rcases counts with ⟨h,g⟩|⟨h,g⟩
  · let k : Fin ft := ⟨0,by omega⟩
    obtain ⟨idx,hidx,location⟩ := readT k
    obtain ⟨a,full⟩ := triangle_full f t s hp ct dt h g (ordT k)
    refine single_selected f t s (profile:=pr) (stop:=idx.val) mem ?_ A idx rfl location a full hp ct cs dt ds
    change (base (i.val,j.val,ft,fs)).2=_
    rw [hidx,st]
    have rt : List.range ft=[0] := by rw [h]; rfl
    have rs : List.range fs=[] := by rw [g]; rfl
    rw [rt,rs]; rfl
  · let k : Fin fs := ⟨0,by omega⟩
    obtain ⟨idx,hidx,location⟩ := readS k
    have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
      ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
        (fun x y => by simpa using (f i).preserves x y) (hp i)
    obtain ⟨a,full⟩ := square_full f t s hq cs ds g h (ordS k)
    refine single_selected f t s (profile:=pr) (stop:=idx.val) mem ?_ A idx rfl location a full hp ct cs dt ds
    change (base (i.val,j.val,ft,fs)).2=_
    rw [hidx,st]
    have rt : List.range ft=[] := by rw [h]; rfl
    have rs : List.range fs=[0] := by rw [g]; rfl
    rw [rt,rs]; rfl

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.one_pass_diagram
