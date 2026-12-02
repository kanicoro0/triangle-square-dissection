import PolygonDissection.ExteriorSeparatedLayout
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

/-- When each disk has one independent pass the order of insertion is
the literal triangle stop followed by the square stop. The two disks
retain their own physical coordinates throughout. -/
theorem across_diagram
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (oneT : Nat.card (Pass t triangleCorners)=1) (oneS : Nat.card (Pass s squareCorners)=1) :
    ∃ a b m, lookup 2 a b=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun j : Fin m.vertices.size => D.point j) (fun j => m.vertices[j.val]!.weight)
        (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧ TableRows m (fun k => (D.point k).val) := by
  obtain ⟨i,j,mem,A,⟨ordT,readT⟩,ordS,readS⟩ := actual_base_assembly f t s hp ct cs dt ds
  let ft := Nat.card (Pass t triangleCorners)
  let fs := Nat.card (Pass s squareCorners)
  let pr : ProfileIndex := (i.val,j.val,ft,fs)
  have budget : ft+fs=2 := by change ft=1 at oneT; change fs=1 at oneS; omega
  have mem' : pr∈recorded 2 := budget ▸ mem
  let kt : Fin ft := ⟨0,by change 0<Nat.card _; omega⟩
  let ks : Fin fs := ⟨0,by change 0<Nat.card _; omega⟩
  obtain ⟨it,posT,locT⟩ := readT kt
  obtain ⟨is,posS,locS⟩ := readS ks
  haveI : Subsingleton (Pass t triangleCorners) := (Nat.card_eq_one_iff_unique.mp oneT).1
  haveI : Subsingleton (Pass s squareCorners) := (Nat.card_eq_one_iff_unique.mp oneS).1
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
    ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
      (fun x y => by simpa using (f i).preserves x y) (hp i)
  obtain ⟨a,nt,atT⟩ := triangle_star f t s hp ct dt (ordT kt) (fun _ => Subsingleton.elim ..)
  obtain ⟨b,ns,atS⟩ := square_star f t s hq cs ds (ordS ks) (fun _ => Subsingleton.elim ..)
  let named := Equiv.sumCongr nt ns
  let e := (Equiv.sumAssoc _ _ _).trans ((Equiv.sumCongr (Equiv.refl _) named).trans
    (splitInventory f t s (triCover t) (sqCover f s)))
  have full : Sum.elim (Sum.elim (outsideLeaf f t s) a.arms) b.arms=e := by
    funext leaf
    rcases leaf with (o|i)|j
    · exact (splitInventory_boundary f t s _ _ o).symm
    · exact atT i
    · exact atS j
  have split : (base pr).2=[it.val,is.val] := by
    rw [posT,posS]; change (base (i.val,j.val,ft,fs)).2=_
    rw [base_stops,getElem!_pos triangleWords i.val i.isLt,getElem!_pos squareWords j.val j.isLt]
    have rt : List.range ft=[0] := by rw [show ft=1 from oneT]; rfl
    have rs : List.range fs=[0] := by rw [show fs=1 from oneS]; rfl
    rw [rt,rs]
    simp only [List.map_cons,List.map_nil,List.cons_append,List.nil_append,Nat.add_zero] <;> rfl
  exact separated_selected f t s mem' split A it is rfl rfl locT locS a b
    (full.symm ▸ e.bijective) hp ct cs dt ds
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.across_diagram
